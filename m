From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: protonvpn-gui: timeout
Date: Sun, 13 Oct 2024 20:22:51 +0000
Message-ID: <307462.c2409112661@nixpkgs.nixlore.dev>
In-Reply-To: <307462@nixpkgs.nixlore.dev>
References: <307462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307462#issuecomment-2409112661
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried it now and I get this:
```
2024-10-13T20:13:28.003663 | proton.vpn.connection.vpnconnector:272 | INFO | CONN:STATE_CHANGED | Disconnected (initial state)
2024-10-13T20:13:28.011242 | proton.vpn.app.gtk.app:57 | INFO | APP:PROCESS_START | self=<app.App object at 0x7fdaceb16100 (proton+vpn+app+gtk+app+App at 0x34db7440)>
2024-10-13T20:13:28.110948 | proton.vpn.app.gtk.services.reconnector.reconnector:97 | INFO | VPN reconnector enabled.
2024-10-13T20:13:30.421370 | proton.vpn.app.gtk.controller:144 | INFO | APP.STARTUP:STARTUP_ACTIONS | Running startup actions
2024-10-13T20:13:30.421531 | proton.vpn.app.gtk.widgets.vpn.vpn_widget:182 | INFO | APP.VPN:WIDGET_READY | VPN widget is ready (load time: 2.31 seconds)
2024-10-13T20:13:30.421636 | proton.vpn.app.gtk.services.refresher.vpn_data_refresher:176 | INFO | APP.VPN_DATA_REFRESHER:ENABLE | VPN data refresher service enabled.
2024-10-13T20:13:30.421702 | proton.vpn.app.gtk.services.refresher.client_config_refresher:70 | INFO | Client config refresher enabled.
2024-10-13T20:13:30.421851 | proton.vpn.app.gtk.services.refresher.client_config_refresher:109 | INFO | Next client config refresh scheduled in 0:00:00
2024-10-13T20:13:30.421906 | proton.vpn.app.gtk.services.refresher.server_list_refresher:76 | INFO | Server list refresher enabled.
2024-10-13T20:13:30.422057 | proton.vpn.app.gtk.services.refresher.certificate_refresher:71 | INFO | Certificate refresher enabled.
2024-10-13T20:13:30.422463 | proton.vpn.app.gtk.services.refresher.certificate_refresher:126 | INFO | Next certificate refresh scheduled in 0:00:00
2024-10-13T20:13:30.422522 | proton.vpn.app.gtk.services.refresher.feature_flags_refresher:70 | INFO | Features refresher enabled.
2024-10-13T20:13:30.422581 | proton.vpn.app.gtk.services.refresher.feature_flags_refresher:109 | INFO | Next features flags refresh scheduled in 1:33:50.036740
2024-10-13T20:13:30.424965 | proton.vpn.session.utils:107 | INFO | API:REQUEST | '/vpn/logicals?SecureCoreFilter=all'
2024-10-13T20:13:32.310522 | proton.vpn.app.gtk.services.reconnector.reconnector:177 | INFO | Network connectivity was detected.
2024-10-13T20:13:32.764622 | proton.vpn.app.gtk.services.refresher.server_list_refresher:128 | INFO | Next server list refresh scheduled in 0:14:45.279512
2024-10-13T20:13:32.764782 | proton.vpn.app.gtk.widgets.main.exception_handler:105 | WARNING | API:ERROR | Authentication required.
Traceback (most recent call last):
  File "/nix/store/85621s27p1jv0d14y27r8snadfs810hk-python3.12-proton-core-0.2.0/lib/python3.12/site-packages/proton/session/api.py", line 159, in async_api_request
    return await self.__async_api_request_internal(endpoint, jsondata, data, additional_headers, method, params, no_condition_check)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/85621s27p1jv0d14y27r8snadfs810hk-python3.12-proton-core-0.2.0/lib/python3.12/site-packages/proton/session/api.py", line 771, in __async_api_request_internal
    return await self.__transport.async_api_request(endpoint, jsondata, data, additional_headers, method, params)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/85621s27p1jv0d14y27r8snadfs810hk-python3.12-proton-core-0.2.0/lib/python3.12/site-packages/proton/session/transports/auto.py", line 126, in async_api_request
    return await asyncio.wait_for(self._current_transport.async_api_request(endpoint, jsondata, data, additional_headers, method, params), self._transport_timeout)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/python3.12/asyncio/tasks.py", line 520, in wait_for
    return await fut
           ^^^^^^^^^
  File "/nix/store/85621s27p1jv0d14y27r8snadfs810hk-python3.12-proton-core-0.2.0/lib/python3.12/site-packages/proton/session/transports/aiohttp.py", line 138, in async_api_request
    raise ProtonAPIError(ret.status, dict(ret.headers), ret_json)
proton.session.exceptions.ProtonAPIError: [HTTP/401, 401] Invalid access token

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/83mnr11bqpad5gs3wh19iabdzxzf1ryg-protonvpn-gui-4.4.4/lib/python3.12/site-packages/proton/vpn/app/gtk/services/refresher/server_list_refresher.py", line 113, in _on_api_call_done
    new_server_list = future_server_list.result()
                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/python3.12/concurrent/futures/_base.py", line 449, in result
    return self.__get_result()
           ^^^^^^^^^^^^^^^^^^^
  File "/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/python3.12/concurrent/futures/_base.py", line 401, in __get_result
    raise self._exception
  File "/nix/store/rvz6xapj2gw1zdbmw2jgv9z87lni1av5-python3.12-proton-vpn-api-core-0.32.2/lib/python3.12/site-packages/proton/vpn/core/api.py", line 201, in fetch_server_list
    return await self._session_holder.session.fetch_server_list()
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/rvz6xapj2gw1zdbmw2jgv9z87lni1av5-python3.12-proton-vpn-api-core-0.32.2/lib/python3.12/site-packages/proton/vpn/session/session.py", line 259, in fetch_server_list
    self._server_list = await self._fetcher.fetch_server_list()
                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/rvz6xapj2gw1zdbmw2jgv9z87lni1av5-python3.12-proton-vpn-api-core-0.32.2/lib/python3.12/site-packages/proton/vpn/session/fetcher.py", line 117, in fetch_server_list
    return await self._server_list_fetcher.fetch()
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/rvz6xapj2gw1zdbmw2jgv9z87lni1av5-python3.12-proton-vpn-api-core-0.32.2/lib/python3.12/site-packages/proton/vpn/session/servers/fetcher.py", line 60, in fetch
    response = await rest_api_request(
               ^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/rvz6xapj2gw1zdbmw2jgv9z87lni1av5-python3.12-proton-vpn-api-core-0.32.2/lib/python3.12/site-packages/proton/vpn/session/utils.py", line 108, in rest_api_request
    response = await session.async_api_request(
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/85621s27p1jv0d14y27r8snadfs810hk-python3.12-proton-core-0.2.0/lib/python3.12/site-packages/proton/session/api.py", line 177, in async_api_request
    raise ProtonAPIAuthenticationNeeded.from_proton_api_error(e)
proton.session.exceptions.ProtonAPIAuthenticationNeeded: [HTTP/401, 401] Invalid access token
2024-10-13T20:13:32.778388 | proton.vpn.connection.states:123 | WARNING | CONN:WARNING | DISCONNECTED state received unexpected event: Down
2024-10-13T20:13:32.780459 | proton.vpn.app.gtk.services.reconnector.reconnector:104 | INFO | VPN reconnector disabled.
2024-10-13T20:13:32.780587 | proton.vpn.app.gtk.services.refresher.client_config_refresher:79 | INFO | Client config refresher disabled.
2024-10-13T20:13:32.780649 | proton.vpn.app.gtk.services.refresher.server_list_refresher:84 | INFO | Server list refresher disabled.
2024-10-13T20:13:32.780697 | proton.vpn.app.gtk.services.refresher.certificate_refresher:88 | INFO | Certificate refresher disabled
2024-10-13T20:13:32.780747 | proton.vpn.app.gtk.services.refresher.feature_flags_refresher:79 | INFO | Features flags refresher disabled.
2024-10-13T20:13:32.780792 | proton.vpn.app.gtk.services.refresher.vpn_data_refresher:169 | INFO | APP.VPN_DATA_REFRESHER:DISABLE | VPN data refresher service disabled.
```
With the linked PR I get presumably the same error but with slightly different log messages. (great..)
```
2024-10-13T20:20:41.709275 | proton.vpn.app.gtk.widgets.vpn.quick_connect_widget:96 | INFO | UI.TRAY:CONNECT | Connect to fastest server
2024-10-13T20:20:41.798758 | proton.vpn.core.connection:348 | INFO | CONN.CONNECT:START | Server: DE#467 / Domain: node-de-16.protonvpn.net / IP: 194.126.177.13 / OpenVPN Ports: ProtocolPorts(udp=[80, 51820, 4569, 1194, 5060], tcp=[443, 7770, 8443]) / WireGuard Ports: ProtocolPorts(udp=[443, 88, 1224, 51820, 500, 4500], tcp=[443]) / Protocol: openvpn-udp / Backend: None
2024-10-13T20:20:41.845581 | proton.vpn.core.connection:448 | INFO | CONN:STATE_CHANGED | Connecting
2024-10-13T20:20:43.177695 | proton.vpn.backend.linux.networkmanager.core.networkmanager:90 | INFO | VPN server REACHABLE.
2024-10-13T20:20:43.244323 | proton.vpn.core.connection:448 | INFO | CONN:STATE_CHANGED | Error
2024-10-13T20:20:43.244470 | proton.vpn.connection.states:353 | WARNING | Reached connection error state: AuthDenied (None)
2024-10-13T20:20:43.248225 | proton.vpn.app.gtk.services.reconnector.reconnector:189 | INFO | VPN connection drop was detected.
2024-10-13T20:20:43.248275 | proton.vpn.app.gtk.services.reconnector.reconnector:198 | INFO | VPN reconnection not possible: fatal connection error.
2024-10-13T20:20:43.248869 | proton.vpn.app.gtk.utils.exception_handler:178 | ERROR | APP:ERROR | Reconnection not possible due to authentication error.
Traceback (most recent call last):
  File "/nix/store/1nalkxb997027kmjpmadwjzyw8kr81g3-protonvpn-gui-4.6.0/lib/python3.12/site-packages/proton/vpn/app/gtk/services/reconnector/reconnector.py", line 146, in _on_reconnection_error
    raise AuthenticationError("Reconnection not possible due to authentication error.")
proton.vpn.connection.exceptions.AuthenticationError: Reconnection not possible due to authentication error.
```
I think I got these errors before but don't remember how I fixed them and then ran into the error I initially reported.

(Yes, I did re-log.)
