From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: protonvpn-gui: timeout
Date: Sun, 28 Apr 2024 13:10:29 +0000
Message-ID: <307462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307462
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

When attempting to connect, I get a spinner and then an incredibly unhelpful error message: `timeout`.

(Proton should get into making operating systems, they could easily rival M$ Windows at least in this quality.)

The log is not any more helpful:
```
2024-04-28T13:00:25.651706 | proton.vpn.app.gtk.widgets.vpn.quick_connect_widget:96 | INFO | UI.TRAY:CONNECT | Connect to fastest server
2024-04-28T13:00:25.700081 | proton.vpn.core.connection:160 | INFO | CONN.CONNECT:START | Server: DE#164 / Domain: node-de-22.protonvpn.net / IP: 149.88.102.97 / OpenVPN Ports: ProtocolPorts(udp=[80, 51820, 4569, 1194, 5060], tcp=[443, 7770, 8443]) / WireGuard Ports: ProtocolPorts(udp=[443, 88, 1224, 51820, 500, 4500], tcp=[443]) / Protocol: openvpn-udp / Backend: None
2024-04-28T13:00:25.700493 | proton.vpn.connection.vpnconnector:238 | INFO | CONN:STATE_CHANGED | Connecting
2024-04-28T13:00:30.898162 | proton.vpn.backend.linux.networkmanager.core.networkmanager:87 | INFO | VPN server NOT reachable.
2024-04-28T13:00:30.898329 | proton.vpn.connection.vpnconnector:238 | INFO | CONN:STATE_CHANGED | Error
2024-04-28T13:00:30.898488 | proton.vpn.connection.states:334 | WARNING | Reached connection error state: Timeout (None)
2024-04-28T13:00:30.901680 | proton.vpn.app.gtk.services.reconnector.reconnector:191 | INFO | VPN connection drop was detected.
2024-04-28T13:00:30.901776 | proton.vpn.app.gtk.services.reconnector.reconnector:133 | INFO | Reconnection attempt #1 scheduled in 2.02 seconds.
```
This is what happens inside NM during that time:
```
Apr 28 14:51:15 HEPHAISTOS NetworkManager[386489]: <info>  [1714308675.4740] manager: (pvpnksintrf0): new Dummy device (/org/freedesktop/NetworkManager/Devices/25)
Apr 28 14:51:15 HEPHAISTOS NetworkManager[386489]: <info>  [1714308675.4745] device (pvpnksintrf0): state change: unmanaged -> unavailable (reason 'managed', sys-iface-state: 'external')
Apr 28 14:51:15 HEPHAISTOS NetworkManager[386489]: <info>  [1714308675.4748] audit: op="connection-add" uuid="1f2cc9c8-9801-4900-8f2c-18a0d1475ac9" name="pvpn-killswitch" pid=406998 uid=1000 result="success"
Apr 28 14:51:15 HEPHAISTOS NetworkManager[386489]: <info>  [1714308675.4751] device (pvpnksintrf0): state change: unavailable -> disconnected (reason 'none', sys-iface-state: 'managed')
Apr 28 14:51:15 HEPHAISTOS NetworkManager[386489]: <info>  [1714308675.4752] policy: auto-activating connection 'pvpn-killswitch' (1f2cc9c8-9801-4900-8f2c-18a0d1475ac9)
Apr 28 14:51:15 HEPHAISTOS NetworkManager[386489]: <info>  [1714308675.4754] device (pvpnksintrf0): Activation: starting connection 'pvpn-killswitch' (1f2cc9c8-9801-4900-8f2c-18a0d1475ac9)
Apr 28 14:51:15 HEPHAISTOS NetworkManager[386489]: <info>  [1714308675.4754] device (pvpnksintrf0): state change: disconnected -> prepare (reason 'none', sys-iface-state: 'managed')
Apr 28 14:51:15 HEPHAISTOS NetworkManager[386489]: <info>  [1714308675.4755] device (pvpnksintrf0): state change: prepare -> config (reason 'none', sys-iface-state: 'managed')
Apr 28 14:51:15 HEPHAISTOS NetworkManager[386489]: <info>  [1714308675.4755] device (pvpnksintrf0): state change: config -> ip-config (reason 'none', sys-iface-state: 'managed')
Apr 28 14:51:15 HEPHAISTOS NetworkManager[386489]: <info>  [1714308675.4757] policy: set 'pvpn-killswitch' (pvpnksintrf0) as default for IPv4 routing and DNS
Apr 28 14:51:15 HEPHAISTOS NetworkManager[386489]: <info>  [1714308675.4758] manager: NetworkManager state is now CONNECTING
Apr 28 14:51:15 HEPHAISTOS NetworkManager[386489]: <info>  [1714308675.4758] policy: set 'pvpn-killswitch' (pvpnksintrf0) as default for IPv6 routing and DNS
Apr 28 14:51:15 HEPHAISTOS NetworkManager[386489]: <info>  [1714308675.4759] dns-mgr: Writing DNS information to /nix/store/fdakwgqga16npcaafjgjfa6fl3q1ga9x-openresolv-3.13.2/bin/resolvconf
Apr 28 14:51:15 HEPHAISTOS systemd[1]: Stopped target Host and Network Name Lookups.
Apr 28 14:51:15 HEPHAISTOS systemd[1]: Stopping Host and Network Name Lookups...
Apr 28 14:51:15 HEPHAISTOS systemd[1]: Stopped target User and Group Name Lookups.
Apr 28 14:51:15 HEPHAISTOS systemd[1]: Stopping User and Group Name Lookups...
Apr 28 14:51:15 HEPHAISTOS systemd[1]: Stopping Name Service Cache Daemon (nsncd)...
Apr 28 14:51:15 HEPHAISTOS systemd[1]: nscd.service: Deactivated successfully.
Apr 28 14:51:15 HEPHAISTOS systemd[1]: Stopped Name Service Cache Daemon (nsncd).
Apr 28 14:51:15 HEPHAISTOS avahi-daemon[1736]: Got SIGHUP, reloading.
Apr 28 14:51:15 HEPHAISTOS NetworkManager[386489]: <info>  [1714308675.5070] device (pvpnksintrf0): state change: ip-config -> ip-check (reason 'none', sys-iface-state: 'managed')
Apr 28 14:51:15 HEPHAISTOS systemd[1]: Starting Name Service Cache Daemon (nsncd)...
Apr 28 14:51:15 HEPHAISTOS systemd[1]: Starting Network Manager Script Dispatcher Service...
Apr 28 14:51:15 HEPHAISTOS nsncd[407873]: Apr 28 12:51:15.548 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 3s }, path: "/var/run/nscd/socket"
Apr 28 14:51:15 HEPHAISTOS systemd[1]: Started Name Service Cache Daemon (nsncd).
Apr 28 14:51:15 HEPHAISTOS systemd[1]: Reached target Host and Network Name Lookups.
Apr 28 14:51:15 HEPHAISTOS systemd[1]: Reached target User and Group Name Lookups.
Apr 28 14:51:15 HEPHAISTOS systemd[1]: Started Network Manager Script Dispatcher Service.
Apr 28 14:51:15 HEPHAISTOS NetworkManager[386489]: <info>  [1714308675.5585] device (pvpnksintrf0): state change: ip-check -> secondaries (reason 'none', sys-iface-state: 'managed')
Apr 28 14:51:15 HEPHAISTOS NetworkManager[386489]: <info>  [1714308675.5586] device (pvpnksintrf0): state change: secondaries -> activated (reason 'none', sys-iface-state: 'managed')
Apr 28 14:51:15 HEPHAISTOS NetworkManager[386489]: <info>  [1714308675.5587] manager: NetworkManager state is now CONNECTED_GLOBAL
Apr 28 14:51:15 HEPHAISTOS NetworkManager[386489]: <info>  [1714308675.5587] device (pvpnksintrf0): Activation: successful, device activated.
Apr 28 14:51:15 HEPHAISTOS NetworkManager[386489]: <info>  [1714308675.5858] manager: (pvpnrouteintrf0): new Dummy device (/org/freedesktop/NetworkManager/Devices/26)
Apr 28 14:51:15 HEPHAISTOS NetworkManager[386489]: <info>  [1714308675.5863] device (pvpnrouteintrf0): state change: unmanaged -> unavailable (reason 'managed', sys-iface-state: 'external')
Apr 28 14:51:15 HEPHAISTOS NetworkManager[386489]: <info>  [1714308675.5866] audit: op="connection-add" uuid="d1b2da81-4251-4a19-aae5-40eed2d3db09" name="pvpn-routed-killswitch" pid=406998 uid=1000 result="success"
Apr 28 14:51:15 HEPHAISTOS NetworkManager[386489]: <info>  [1714308675.5869] device (pvpnrouteintrf0): state change: unavailable -> disconnected (reason 'none', sys-iface-state: 'managed')
Apr 28 14:51:15 HEPHAISTOS NetworkManager[386489]: <info>  [1714308675.5871] policy: auto-activating connection 'pvpn-routed-killswitch' (d1b2da81-4251-4a19-aae5-40eed2d3db09)
Apr 28 14:51:15 HEPHAISTOS NetworkManager[386489]: <info>  [1714308675.5872] device (pvpnrouteintrf0): Activation: starting connection 'pvpn-routed-killswitch' (d1b2da81-4251-4a19-aae5-40eed2d3db09)
Apr 28 14:51:15 HEPHAISTOS NetworkManager[386489]: <info>  [1714308675.5872] device (pvpnrouteintrf0): state change: disconnected -> prepare (reason 'none', sys-iface-state: 'managed')
Apr 28 14:51:15 HEPHAISTOS NetworkManager[386489]: <info>  [1714308675.5873] device (pvpnrouteintrf0): state change: prepare -> config (reason 'none', sys-iface-state: 'managed')
Apr 28 14:51:15 HEPHAISTOS NetworkManager[386489]: <info>  [1714308675.5873] device (pvpnrouteintrf0): state change: config -> ip-config (reason 'none', sys-iface-state: 'managed')
Apr 28 14:51:15 HEPHAISTOS NetworkManager[386489]: <info>  [1714308675.5890] dns-mgr: Writing DNS information to /nix/store/fdakwgqga16npcaafjgjfa6fl3q1ga9x-openresolv-3.13.2/bin/resolvconf
Apr 28 14:51:15 HEPHAISTOS NetworkManager[386489]: <info>  [1714308675.5995] device (pvpnrouteintrf0): state change: ip-config -> ip-check (reason 'none', sys-iface-state: 'managed')
Apr 28 14:51:15 HEPHAISTOS NetworkManager[386489]: <info>  [1714308675.6051] device (pvpnrouteintrf0): state change: ip-check -> secondaries (reason 'none', sys-iface-state: 'managed')
Apr 28 14:51:15 HEPHAISTOS NetworkManager[386489]: <info>  [1714308675.6051] device (pvpnrouteintrf0): state change: secondaries -> activated (reason 'none', sys-iface-state: 'managed')
Apr 28 14:51:15 HEPHAISTOS NetworkManager[386489]: <info>  [1714308675.6053] device (pvpnrouteintrf0): Activation: successful, device activated.
Apr 28 14:51:15 HEPHAISTOS NetworkManager[386489]: <info>  [1714308675.6124] device (pvpnksintrf0): state change: activated -> deactivating (reason 'connection-removed', sys-iface-state: 'managed')
Apr 28 14:51:15 HEPHAISTOS NetworkManager[386489]: <info>  [1714308675.6127] audit: op="connection-delete" uuid="1f2cc9c8-9801-4900-8f2c-18a0d1475ac9" name="pvpn-killswitch" pid=406998 uid=1000 result="success"
Apr 28 14:51:15 HEPHAISTOS NetworkManager[386489]: <info>  [1714308675.6129] device (pvpnksintrf0): state change: deactivating -> disconnected (reason 'connection-removed', sys-iface-state: 'managed')
Apr 28 14:51:15 HEPHAISTOS NetworkManager[386489]: <info>  [1714308675.6149] dns-mgr: Writing DNS information to /nix/store/fdakwgqga16npcaafjgjfa6fl3q1ga9x-openresolv-3.13.2/bin/resolvconf
Apr 28 14:51:15 HEPHAISTOS NetworkManager[386489]: <info>  [1714308675.6765] policy: set 'Wired connection 1' (enp13s0) as default for IPv4 routing and DNS
Apr 28 14:51:15 HEPHAISTOS NetworkManager[386489]: <info>  [1714308675.6766] policy: set 'pvpn-routed-killswitch' (pvpnrouteintrf0) as default for IPv6 routing and DNS
Apr 28 14:51:15 HEPHAISTOS NetworkManager[386489]: <info>  [1714308675.6784] dns-mgr: Writing DNS information to /nix/store/fdakwgqga16npcaafjgjfa6fl3q1ga9x-openresolv-3.13.2/bin/resolvconf
Apr 28 14:51:15 HEPHAISTOS NetworkManager[386489]: <info>  [1714308675.7525] device (pvpnksintrf0): state change: disconnected -> unmanaged (reason 'user-requested', sys-iface-state: 'managed')
Apr 28 14:51:20 HEPHAISTOS NetworkManager[386489]: <info>  [1714308680.6854] device (pvpnrouteintrf0): state change: activated -> deactivating (reason 'connection-removed', sys-iface-state: 'managed')
Apr 28 14:51:20 HEPHAISTOS NetworkManager[386489]: <info>  [1714308680.6861] audit: op="connection-delete" uuid="d1b2da81-4251-4a19-aae5-40eed2d3db09" name="pvpn-routed-killswitch" pid=406998 uid=1000 result="success"
Apr 28 14:51:20 HEPHAISTOS NetworkManager[386489]: <info>  [1714308680.6936] device (pvpnrouteintrf0): state change: deactivating -> disconnected (reason 'connection-removed', sys-iface-state: 'managed')
Apr 28 14:51:20 HEPHAISTOS NetworkManager[386489]: <info>  [1714308680.6938] dns-mgr: Writing DNS information to /nix/store/fdakwgqga16npcaafjgjfa6fl3q1ga9x-openresolv-3.13.2/bin/resolvconf
Apr 28 14:51:20 HEPHAISTOS systemd[1]: Stopped target Host and Network Name Lookups.
Apr 28 14:51:20 HEPHAISTOS systemd[1]: Stopping Host and Network Name Lookups...
Apr 28 14:51:20 HEPHAISTOS systemd[1]: Stopped target User and Group Name Lookups.
Apr 28 14:51:20 HEPHAISTOS systemd[1]: Stopping User and Group Name Lookups...
Apr 28 14:51:20 HEPHAISTOS systemd[1]: Stopping Name Service Cache Daemon (nsncd)...
Apr 28 14:51:20 HEPHAISTOS systemd[1]: nscd.service: Deactivated successfully.
Apr 28 14:51:20 HEPHAISTOS systemd[1]: Stopped Name Service Cache Daemon (nsncd).
Apr 28 14:51:20 HEPHAISTOS avahi-daemon[1736]: Got SIGHUP, reloading.
Apr 28 14:51:20 HEPHAISTOS NetworkManager[386489]: <info>  [1714308680.7237] policy: set 'Wired connection 1' (enp13s0) as default for IPv6 routing and DNS
Apr 28 14:51:20 HEPHAISTOS NetworkManager[386489]: <info>  [1714308680.7238] dns-mgr: Writing DNS information to /nix/store/fdakwgqga16npcaafjgjfa6fl3q1ga9x-openresolv-3.13.2/bin/resolvconf
Apr 28 14:51:20 HEPHAISTOS systemd[1]: Starting Name Service Cache Daemon (nsncd)...
Apr 28 14:51:20 HEPHAISTOS nsncd[408014]: Apr 28 12:51:20.768 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 3s }, path: "/var/run/nscd/socket"
Apr 28 14:51:20 HEPHAISTOS systemd[1]: Started Name Service Cache Daemon (nsncd).
Apr 28 14:51:20 HEPHAISTOS systemd[1]: Reached target Host and Network Name Lookups.
Apr 28 14:51:20 HEPHAISTOS systemd[1]: Reached target User and Group Name Lookups.
Apr 28 14:51:20 HEPHAISTOS NetworkManager[386489]: <info>  [1714308680.7845] device (pvpnrouteintrf0): state change: disconnected -> unmanaged (reason 'user-requested', sys-iface-state: 'managed')
Apr 28 14:51:30 HEPHAISTOS systemd[1]: NetworkManager-dispatcher.service: Deactivated successfully.
```
So it appears to be doing something; setting up the leak protection and the tunnel interface(?).

What I find weird is that systemd/NM stops those targets and also nsncd. That might be part of the problem? No nsncd, no DNS. Though I don't know how pvpn is supposed to work here?

I'd really like to see the diff to a successful log here because, apparently, it's working for others in https://github.com/NixOS/nixpkgs/pull/302011.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set up a secret service
2. `protonvpn-app`
3. "Quick connect"

### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

Running i3 on X11 but that shouldn't matter.

For testing, my secret service implementation is keepassxc's. It's unlocked and working (I can see ProtonVPN adding its entries).

### Notify maintainers

@WolfangAukang (also CC @JohnRTitor @pbsds @Andreas02-dev)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

NixOS/nixpkgs@7bb2ccd8cdc44c91edba16c48d2c8f331fb3d856

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/307462
