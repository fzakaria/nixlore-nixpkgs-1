From: "vendion" <vendion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: protonvpn-gui: issues connecting to VPN regardless of protocal.
Date: Wed, 10 Jun 2026 14:43:08 +0000
Message-ID: <425431.c4671439467@nixpkgs.nixlore.dev>
In-Reply-To: <425431@nixpkgs.nixlore.dev>
References: <425431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425431#issuecomment-4671439467
X-GitHub-Login: vendion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if the issues that I am having now are related to this issue or if it is a different issue altogether. I tried switching the protocol used, toggling the netshield settings, the NAT settings, etc., to no avail. When I try to connect to the VPN the app throws the following error.
````
2026-06-10T14:36:17.702621+00:00 | proton.vpn.app.gtk.utils.exception_handler:278 | CRITICAL | APP:CRASH | Unexpected error.
Traceback (most recent call last):
  File "/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/asyncio/tasks.py", line 507, in wait_for
    return await fut
           ^^^^^^^^^
asyncio.exceptions.CancelledError

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/concurrent/futures/_base.py", line 449, in result
    return self.__get_result()
           ~~~~~~~~~~~~~~~~~^^
  File "/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/concurrent/futures/_base.py", line 401, in __get_result
    raise self._exception
  File "/nix/store/gm9byxkzbcaqmz72njk98lhhrmby9mcs-python3.13-proton-vpn-api-core-5.0.1/lib/python3.13/site-packages/proton/vpn/core/vpnconnector.py", line 394, in connect
    await self._on_connection_event(
        events.Up(events.EventContext(connection=connection))
    )
  File "/nix/store/gm9byxkzbcaqmz72njk98lhhrmby9mcs-python3.13-proton-vpn-api-core-5.0.1/lib/python3.13/site-packages/proton/vpn/core/vpnconnector.py", line 463, in _on_connection_event
    event = await self._handle_on_event(event)
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/gm9byxkzbcaqmz72njk98lhhrmby9mcs-python3.13-proton-vpn-api-core-5.0.1/lib/python3.13/site-packages/proton/vpn/core/vpnconnector.py", line 448, in _handle_on_event
    return await self._update_state(new_state)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/gm9byxkzbcaqmz72njk98lhhrmby9mcs-python3.13-proton-vpn-api-core-5.0.1/lib/python3.13/site-packages/proton/vpn/core/vpnconnector.py", line 499, in _update_state
    new_event = await self._current_state.run_tasks()
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/gm9byxkzbcaqmz72njk98lhhrmby9mcs-python3.13-proton-vpn-api-core-5.0.1/lib/python3.13/site-packages/proton/vpn/connection/states.py", line 257, in run_tasks
    await self.context.kill_switch.enable(
    ...<2 lines>...
    )
  File "/nix/store/gm9byxkzbcaqmz72njk98lhhrmby9mcs-python3.13-proton-vpn-api-core-5.0.1/lib/python3.13/site-packages/proton/vpn/backend/networkmanager/killswitch/wireguard/wgkillswitch.py", line 64, in enable
    await self._ks_handler.add_kill_switch_connection(permanent)
  File "/nix/store/gm9byxkzbcaqmz72njk98lhhrmby9mcs-python3.13-proton-vpn-api-core-5.0.1/lib/python3.13/site-packages/proton/vpn/backend/networkmanager/killswitch/wireguard/killswitch_connection_handler.py", line 134, in add_kill_switch_connection
    await _wrap_future(
        self.nm_client.add_connection_async(kill_switch.connection, save_to_disk=permanent)
    )
  File "/nix/store/gm9byxkzbcaqmz72njk98lhhrmby9mcs-python3.13-proton-vpn-api-core-5.0.1/lib/python3.13/site-packages/proton/vpn/backend/networkmanager/killswitch/wireguard/killswitch_connection_handler.py", line 56, in _wrap_future
    return await asyncio.wait_for(
           ^^^^^^^^^^^^^^^^^^^^^^^
    ...<2 lines>...
    )
    ^
  File "/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/asyncio/tasks.py", line 506, in wait_for
    async with timeouts.timeout(timeout):
               ~~~~~~~~~~~~~~~~^^^^^^^^^
  File "/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/asyncio/timeouts.py", line 116, in __aexit__
    raise TimeoutError from exc_val
TimeoutError
2026-06-10T14:36:17.822439+00:00 | urllib3.connectionpool:868 | WARNING | Retrying (Retry(total=2, connect=None, read=None, redirect=None, status=None)) after connection broken by 'NewConnectionError("HTTPSConnection(host='vpn-api.proton.me', port=443): Failed to establish a new connection: [Errno 16] Device or resource busy")': /core/v4/reports/sentry/api/25/envelope/
2026-06-10T14:36:17.824534+00:00 | urllib3.connectionpool:868 | WARNING | Retrying (Retry(total=1, connect=None, read=None, redirect=None, status=None)) after connection broken by 'NewConnectionError("HTTPSConnection(host='vpn-api.proton.me', port=443): Failed to establish a new connection: [Errno 16] Device or resource busy")': /core/v4/reports/sentry/api/25/envelope/
2026-06-10T14:36:17.825671+00:00 | urllib3.connectionpool:868 | WARNING | Retrying (Retry(total=0, connect=None, read=None, redirect=None, status=None)) after connection broken by 'NewConnectionError("HTTPSConnection(host='vpn-api.proton.me', port=443): Failed to establish a new connection: [Errno 16] Device or resource busy")': /core/v4/reports/sentry/api/25/envelope/
2026-06-10T14:36:25.915603+00:00 | proton.vpn.app.gtk.widgets.vpn.quick_connect_widget:110 | INFO | UI:DISCONNECT | Disconnect from VPN
2026-06-10T14:36:25.916605+00:00 | proton.vpn.core.vpnconnector:477 | INFO | CONN:STATE_CHANGED | Disconnecting
2026-06-10T14:36:25.917100+00:00 | proton.vpn.core.vpnconnector:477 | INFO | CONN:STATE_CHANGED | Disconnected
2026-06-10T14:36:25.918115+00:00 | proton.vpn.connection.persistence:112 | WARNING | CONN.PERSISTENCE:REMOVE | Connection persistence not found when trying to remove it: /home/vendion/.cache/Proton/VPN/connection/connection_persistence.json
2026-06-10T14:36:26.163951+00:00 | proton.vpn.app.gtk.services.reconnector.reconnector:227 | INFO | VPN connection is disconnected.
2026-06-10T14:36:29.776964+00:00 | proton.vpn.app.gtk.widgets.main.tray_indicator:234 | INFO | UI.TRAY:CONNECT | Connect to US
2026-06-10T14:36:30.038096+00:00 | proton.vpn.core.vpnconnector:375 | INFO | CONN.CONNECT:START | Server: US-GA#491 / Domain: node-us-395.protonvpn.net / IP: 89.222.103.4 / OpenVPN Ports: ProtocolPorts(udp=[80, 51820, 4569, 1194, 5060], tcp=[443, 7770, 8443], tls=[]) / WireGuard Ports: ProtocolPorts(udp=[443, 88, 1224, 51820, 500, 4500], tcp=[443], tls=[443]) / Protocol: wireguard / Backend: None
2026-06-10T14:36:30.042033+00:00 | proton.vpn.core.vpnconnector:477 | INFO | CONN:STATE_CHANGED | Connecting
2026-06-10T14:36:40.050159+00:00 | proton.vpn.app.gtk.utils.exception_handler:278 | CRITICAL | APP:CRASH | Unexpected error.
Traceback (most recent call last):
  File "/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/asyncio/tasks.py", line 507, in wait_for
    return await fut
           ^^^^^^^^^
asyncio.exceptions.CancelledError

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/concurrent/futures/_base.py", line 449, in result                                                               return self.__get_result()                                                                                                                                                                            ~~~~~~~~~~~~~~~~~^^                                                                                                                                                                   File "/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/concurrent/futures/_base.py", line 401, in __get_result                                                         raise self._exception                                                                                                                                                                        File "/nix/store/gm9byxkzbcaqmz72njk98lhhrmby9mcs-python3.13-proton-vpn-api-core-5.0.1/lib/python3.13/site-packages/proton/vpn/core/vpnconnector.py", line 394, in connect
    await self._on_connection_event(
        events.Up(events.EventContext(connection=connection))
    )
  File "/nix/store/gm9byxkzbcaqmz72njk98lhhrmby9mcs-python3.13-proton-vpn-api-core-5.0.1/lib/python3.13/site-packages/proton/vpn/core/vpnconnector.py", line 463, in _on_connection_event
    event = await self._handle_on_event(event)
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/gm9byxkzbcaqmz72njk98lhhrmby9mcs-python3.13-proton-vpn-api-core-5.0.1/lib/python3.13/site-packages/proton/vpn/core/vpnconnector.py", line 448, in _handle_on_event
    return await self._update_state(new_state)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/gm9byxkzbcaqmz72njk98lhhrmby9mcs-python3.13-proton-vpn-api-core-5.0.1/lib/python3.13/site-packages/proton/vpn/core/vpnconnector.py", line 499, in _update_state
    new_event = await self._current_state.run_tasks()
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/gm9byxkzbcaqmz72njk98lhhrmby9mcs-python3.13-proton-vpn-api-core-5.0.1/lib/python3.13/site-packages/proton/vpn/connection/states.py", line 257, in run_tasks
    await self.context.kill_switch.enable(
    ...<2 lines>...
    )
  File "/nix/store/gm9byxkzbcaqmz72njk98lhhrmby9mcs-python3.13-proton-vpn-api-core-5.0.1/lib/python3.13/site-packages/proton/vpn/backend/networkmanager/killswitch/wireguard/wgkillswitch.py", line 64, in enable
    await self._ks_handler.add_kill_switch_connection(permanent)
  File "/nix/store/gm9byxkzbcaqmz72njk98lhhrmby9mcs-python3.13-proton-vpn-api-core-5.0.1/lib/python3.13/site-packages/proton/vpn/backend/networkmanager/killswitch/wireguard/killswitch_connection_handler.py", line 134, in add_kill_switch_connection
    await _wrap_future(
        self.nm_client.add_connection_async(kill_switch.connection, save_to_disk=permanent)
    )
  File "/nix/store/gm9byxkzbcaqmz72njk98lhhrmby9mcs-python3.13-proton-vpn-api-core-5.0.1/lib/python3.13/site-packages/proton/vpn/backend/networkmanager/killswitch/wireguard/killswitch_connection_handler.py", line 56, in _wrap_future
    return await asyncio.wait_for(
           ^^^^^^^^^^^^^^^^^^^^^^^
    ...<2 lines>...
    )
    ^
  File "/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/asyncio/tasks.py", line 506, in wait_for
    async with timeouts.timeout(timeout):
               ~~~~~~~~~~~~~~~~^^^^^^^^^
  File "/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/asyncio/timeouts.py", line 116, in __aexit__
    raise TimeoutError from exc_val                                                                                                                                                            TimeoutError
```
