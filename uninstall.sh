# log out first, while tailscaled is still running, so this device's key is expired on the tailnet
/opt/tailscale/tailscale logout || echo "WARNING: could not log out. Remove this device from the Tailscale admin console."
systemctl stop tailscaled
systemctl disable tailscaled
rm /etc/systemd/system/tailscaled.service
rm -rf /etc/systemd/system/tailscaled.service.d
rm /etc/default/tailscaled
rm /etc/profile.d/tailscale.sh
rm /etc/atomic-update.conf.d/tailscale.conf
rm -rf /opt/tailscale
# delete the device's keys and state
rm -rf /var/lib/tailscale /var/cache/tailscale
systemctl daemon-reload
