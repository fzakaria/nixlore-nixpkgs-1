From: "orbera" <orbera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: protonvpn-gui: issues connecting to VPN regardless of protocal.
Date: Thu, 05 Feb 2026 11:01:31 +0000
Message-ID: <425431.c3852832598@nixpkgs.nixlore.dev>
In-Reply-To: <425431@nixpkgs.nixlore.dev>
References: <425431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425431#issuecomment-3852832598
X-GitHub-Login: orbera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Stable 25.11, I'm having a similar issue, albeit with different error messages, even after trying every fix here and across what I could find online. "We're sorry, an unexpected error occured.Please try again." no matter which settings are changed.

###### full log from running `protonvpn-app` (it's a very similar log with wireguard enabled):
```
2026-02-05T10:15:46.061134+00:00 | proton.vpn.split_tunneling.interface:52 | WARNING | Split tunneling backend not found
2026-02-05T10:15:46.438399+00:00 | proton.vpn.core.connection:508 | INFO | CONN:STATE_CHANGED | Disconnected (initial state)
2026-02-05T10:15:46.439692+00:00 | proton.vpn.app.gtk.app:57 | INFO | APP:PROCESS_START | self=<app.App object at 0x7fc7b3503800 (proton+vpn+app+gtk+app+App at 0x5582b82b1100)>
2026-02-05T10:15:46.487786+00:00 | proton.vpn.core.api:147 | WARNING | is_fido2_lib_available is deprecated, use is_fido2_available instead
2026-02-05T10:15:46.488060+00:00 | proton.vpn.core.api:147 | WARNING | is_fido2_lib_available is deprecated, use is_fido2_available instead
2026-02-05T10:15:46.497613+00:00 | proton.vpn.core.refresher.vpn_data_refresher:200 | INFO | APP.VPN_DATA_REFRESHER:ENABLE | VPN data refresher service enabled.
2026-02-05T10:15:46.497737+00:00 | proton.vpn.core.refresher.vpn_data_refresher:208 | INFO | Next client config refresh scheduled in 1:09:00.907281
2026-02-05T10:15:46.497808+00:00 | proton.vpn.core.refresher.vpn_data_refresher:217 | INFO | Next server list refresh scheduled in 0:00:00
2026-02-05T10:15:46.498264+00:00 | proton.vpn.core.refresher.vpn_data_refresher:226 | INFO | Next certificate refresh scheduled in 5 days, 3:46:25.501764
2026-02-05T10:15:46.498335+00:00 | proton.vpn.core.refresher.vpn_data_refresher:235 | INFO | Next feature flags refresh scheduled in 0:00:00
2026-02-05T10:15:46.498642+00:00 | proton.vpn.session.utils:108 | INFO | API:REQUEST | '/vpn/v1/loads'
2026-02-05T10:15:46.498788+00:00 | proton.vpn.session.utils:108 | INFO | API:REQUEST | '/feature/v2/frontend'
2026-02-05T10:15:46.523711+00:00 | proton.vpn.app.gtk.services.reconnector.reconnector:96 | INFO | VPN reconnector enabled.
2026-02-05T10:15:46.781546+00:00 | proton.vpn.app.gtk.controller:187 | INFO | APP.STARTUP:STARTUP_ACTIONS | Running startup actions
2026-02-05T10:15:46.781663+00:00 | proton.vpn.app.gtk.widgets.vpn.vpn_widget:199 | INFO | APP.VPN:WIDGET_READY | VPN widget is ready (load time: 0.28 seconds)

(.protonvpn-app-wrapped:13934): Gtk-CRITICAL **: 02:15:46.782: gtk_widget_get_scale_factor: assertion 'GTK_IS_WIDGET (widget)' failed
2026-02-05T10:15:46.807831+00:00 | proton.vpn.app.gtk.services.reconnector.reconnector:181 | INFO | Network connectivity was detected.
2026-02-05T10:15:47.575929+00:00 | proton.vpn.session.utils:112 | INFO | API:RESPONSE | '/feature/v2/frontend'
2026-02-05T10:15:47.577550+00:00 | proton.vpn.core.refresher.feature_flags_refresher:94 | INFO | Next feature flag refresh scheduled in 2:02:42.449151
2026-02-05T10:15:48.827093+00:00 | proton.vpn.session.utils:112 | INFO | API:RESPONSE | '/vpn/v1/loads'
2026-02-05T10:15:49.085889+00:00 | proton.vpn.app.gtk.widgets.vpn.quick_connect_widget:104 | INFO | UI.TRAY:CONNECT | Connect to fastest server
2026-02-05T10:15:49.637236+00:00 | proton.vpn.core.refresher.server_list_refresher:89 | INFO | Next server list refresh scheduled in 0:13:47.066799
2026-02-05T10:15:49.653130+00:00 | proton.vpn.core.connection:400 | INFO | CONN.CONNECT:START | Server: US-CA#838 / Domain: node-us-401.protonvpn.net / IP: 79.127.185.162 / OpenVPN Ports: ProtocolPorts(udp=[80, 51820, 4569, 1194, 5060], tcp=[443, 7770, 8443]) / WireGuard Ports: ProtocolPorts(udp=[443, 88, 1224, 51820, 500, 4500], tcp=[443]) / Protocol: openvpn-udp / Backend: None
2026-02-05T10:15:49.654072+00:00 | proton.vpn.core.connection:415 | INFO | Using certificate based authentication for openvpn: True
2026-02-05T10:15:49.815481+00:00 | proton.vpn.app.gtk.widgets.vpn.serverlist.serverlist:144 | INFO | Partial server list widget update completed in 0.16 seconds.
2026-02-05T10:15:49.841382+00:00 | proton.vpn.core.connection:508 | INFO | CONN:STATE_CHANGED | Connecting
2026-02-05T10:15:49.847988+00:00 | proton.vpn.app.gtk.utils.exception_handler:278 | CRITICAL | APP:CRASH | Unexpected error.
Traceback (most recent call last):
  File "/nix/store/cdaifv92znxy5ai4sawricjl0p5b9sgf-python3-3.13.11/lib/python3.13/concurrent/futures/_base.py", line 449, in result
    return self.__get_result()
           ~~~~~~~~~~~~~~~~~^^
  File "/nix/store/cdaifv92znxy5ai4sawricjl0p5b9sgf-python3-3.13.11/lib/python3.13/concurrent/futures/_base.py", line 401, in __get_result
    raise self._exception
  File "/nix/store/5wjakn7ay8pihnbf2bqlv0vm8xcqa8h6-python3.13-proton-vpn-api-core-4.13.2/lib/python3.13/site-packages/proton/vpn/core/connection.py", line 425, in connect
    await self._on_connection_event(
        events.Up(events.EventContext(connection=connection))
    )
  File "/nix/store/5wjakn7ay8pihnbf2bqlv0vm8xcqa8h6-python3.13-proton-vpn-api-core-4.13.2/lib/python3.13/site-packages/proton/vpn/core/connection.py", line 494, in _on_connection_event
    event = await self._handle_on_event(event)
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/5wjakn7ay8pihnbf2bqlv0vm8xcqa8h6-python3.13-proton-vpn-api-core-4.13.2/lib/python3.13/site-packages/proton/vpn/core/connection.py", line 479, in _handle_on_event
    return await self._update_state(new_state)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/5wjakn7ay8pihnbf2bqlv0vm8xcqa8h6-python3.13-proton-vpn-api-core-4.13.2/lib/python3.13/site-packages/proton/vpn/core/connection.py", line 530, in _update_state
    new_event = await self._current_state.run_tasks()
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/5wjakn7ay8pihnbf2bqlv0vm8xcqa8h6-python3.13-proton-vpn-api-core-4.13.2/lib/python3.13/site-packages/proton/vpn/connection/states.py", line 257, in run_tasks
    await self.context.kill_switch.enable(
    ...<2 lines>...
    )
  File "/nix/store/a4jwxxaixzpqf1sjmph6szpp03dmg30y-python3.13-proton-vpn-network-manager-0.13.4/lib/python3.13/site-packages/proton/vpn/backend/linux/networkmanager/killswitch/default/nmkillswitch.py", line 63, in enable
    await self._ks_handler.add_full_killswitch_connection(permanent)
  File "/nix/store/a4jwxxaixzpqf1sjmph6szpp03dmg30y-python3.13-proton-vpn-network-manager-0.13.4/lib/python3.13/site-packages/proton/vpn/backend/linux/networkmanager/killswitch/default/killswitch_connection_handler.py", line 155, in add_full_killswitch_connection
    await _wrap_future(
        self.nm_client.add_connection_async(kill_switch.connection, save_to_disk=permanent)
    )
  File "/nix/store/a4jwxxaixzpqf1sjmph6szpp03dmg30y-python3.13-proton-vpn-network-manager-0.13.4/lib/python3.13/site-packages/proton/vpn/backend/linux/networkmanager/killswitch/default/killswitch_connection_handler.py", line 53, in _wrap_future
    return await asyncio.wait_for(
           ^^^^^^^^^^^^^^^^^^^^^^^
    ...<2 lines>...
    )
    ^
  File "/nix/store/cdaifv92znxy5ai4sawricjl0p5b9sgf-python3-3.13.11/lib/python3.13/asyncio/tasks.py", line 507, in wait_for
    return await fut
           ^^^^^^^^^
  File "/nix/store/a4jwxxaixzpqf1sjmph6szpp03dmg30y-python3.13-proton-vpn-network-manager-0.13.4/lib/python3.13/site-packages/proton/vpn/backend/linux/networkmanager/killswitch/default/nmclient.py", line 179, in _on_connection_added
    nm_client.add_connection_finish(res)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^
RuntimeError: Error setting adding KS connection: nm_client=<NM.Client object at 0x7fc7b1b6dd40 (NMClient at 0x7fc79800eee0)>, res=<Gio.Task object at 0x7fc7a4d3d000 (GTask at 0x7fc79802dac0)>
2026-02-05T10:15:55.017722+00:00 | proton.vpn.app.gtk.widgets.vpn.connection_status_widget:86 | INFO | UI:DISCONNECT | Disconnect from VPN
2026-02-05T10:15:55.018101+00:00 | proton.vpn.core.connection:508 | INFO | CONN:STATE_CHANGED | Disconnecting
2026-02-05T10:15:55.018306+00:00 | proton.vpn.core.connection:508 | INFO | CONN:STATE_CHANGED | Disconnected
2026-02-05T10:15:55.018610+00:00 | proton.vpn.connection.persistence:112 | WARNING | CONN.PERSISTENCE:REMOVE | Connection persistence not found when trying to remove it: /home/orbera/.cache/Proton/VPN/connection/connection_persistence.json
2026-02-05T10:15:55.020544+00:00 | proton.vpn.app.gtk.services.reconnector.reconnector:226 | INFO | VPN connection is disconnected.
2026-02-05T10:15:57.613813+00:00 | proton.vpn.connection.states:138 | WARNING | CONN:WARNING | DISCONNECTED state received unexpected event: Down
2026-02-05T10:15:57.613940+00:00 | proton.vpn.app.gtk.services.reconnector.reconnector:103 | INFO | VPN reconnector disabled.
2026-02-05T10:15:57.614155+00:00 | proton.vpn.core.refresher.vpn_data_refresher:194 | INFO | APP.VPN_DATA_REFRESHER:DISABLE | VPN data refresher service disabled.
```
\
\
my attempts at fixing (all currently on):
###### in `configuration.nix`:
```
networking.networkmanager.enable = true;
networking.networkmanager.plugins = with pkgs; [
  networkmanager-fortisslvpn
  networkmanager-iodine
  networkmanager-l2tp
  networkmanager-openconnect
  networkmanager-openvpn
  networkmanager-sstp
  networkmanager-vpnc
  networkmanager-strongswan
];
networking.firewall.checkReversePath = false;
environment.systemPackages = with pkgs; [
    # ...
    openvpn
    protonvpn-gui
    python313Packages.proton-vpn-network-manager
    python313Packages.proton-core
    python313Packages.proton-vpn-api-core
    python313Packages.proton-vpn-local-agent
    python313Packages.pycairo
    python313Packages.pygobject3
    python313Packages.pyxdg
    # ...
];
```
\
\
From what I've seen from forum posts, some are really struggling with getting this app to work at all, opting to manually configure their protonvpn connection through openvpn (tried but it still didn't seem to touch networkmanager), while others seem to add protonvpn-gui to their pkgs and have it work out of the box. I'm not sure where this discrepancy is coming from, perhaps older versions?

---

#### my extra system info:
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.68, NixOS, 25.11 (Xantusia), 25.11.20260203.e576e3c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/kgp2lkqawayipws2p64flyp06sgzzf0r-source`
```
```
$ nmcli
enp10s0: connected to ethPort
        "Realtek RTL8111/8168/8211/8411"
        ethernet (r8169), 30:C5:99:16:EF:0A, hw, mtu 1500
        ip4 default
        inet4 192.168.2.51/16
        inet4 192.168.7.13/22
        route4 192.168.4.0/22 metric 100
        route4 default via 192.168.4.1 metric 100
        route4 default via 192.168.1.1 metric 100
        route4 192.168.0.0/16 metric 100
        inet6 2620:fe::fe/64
        inet6 fe80::12e9:fad9:f0ae:1d6f/64
        route6 fe80::/64 metric 1024
        route6 2620:fe::/64 metric 100

lo: connected (externally) to lo
        "lo"
        loopback (unknown), 00:00:00:00:00:00, sw, mtu 65536
        inet4 127.0.0.1/8
        inet6 ::1/128

DNS configuration:
        servers: 9.9.9.9 149.112.112.112
        interface: enp10s0
```
[configuration.nix](https://orbera.neocities.org/configuration.txt)

[~/.config/Proton/VPN/settings.json](https://orbera.neocities.org/settings.json)
