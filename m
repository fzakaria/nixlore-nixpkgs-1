From: "vendion" <vendion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: protonvpn-gui: issues connecting to VPN regardless of protocal.
Date: Wed, 16 Jul 2025 00:37:35 +0000
Message-ID: <425431.c3076359820@nixpkgs.nixlore.dev>
In-Reply-To: <425431@nixpkgs.nixlore.dev>
References: <425431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425431#issuecomment-3076359820
X-GitHub-Login: vendion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried and I get the same error when trying to connect using openvpn:
```
2025-07-16T00:35:37.615406+00:00 | proton.vpn.core.connection:472 | INFO | CONN:STATE_CHANGED | Disconnected (initial state)
2025-07-16T00:35:37.631774+00:00 | proton.vpn.app.gtk.app:57 | INFO | APP:PROCESS_START | self=<app.App object at 0x7fd05e3e9a00 (proton+vpn+app+gtk+app+App at 0x1d8ee3e0)>
2025-07-16T00:35:37.930575+00:00 | proton.vpn.core.refresher.vpn_data_refresher:167 | INFO | APP.VPN_DATA_REFRESHER:ENABLE | VPN data refresher service enabled.
2025-07-16T00:35:37.930766+00:00 | proton.vpn.core.refresher.vpn_data_refresher:175 | INFO | Next client config refresh scheduled in 0:00:00
2025-07-16T00:35:37.930898+00:00 | proton.vpn.core.refresher.vpn_data_refresher:184 | INFO | Next server list refresh scheduled in 0:00:00
2025-07-16T00:35:37.931597+00:00 | proton.vpn.core.refresher.vpn_data_refresher:193 | INFO | Next certificate refresh scheduled in 4 days, 18:20:59.068459
2025-07-16T00:35:37.931731+00:00 | proton.vpn.core.refresher.vpn_data_refresher:202 | INFO | Next feature flags refresh scheduled in 0:00:00
2025-07-16T00:35:37.932016+00:00 | proton.vpn.session.utils:107 | INFO | API:REQUEST | '/vpn/v2/clientconfig'
2025-07-16T00:35:37.932479+00:00 | proton.vpn.session.utils:107 | INFO | API:REQUEST | '/vpn/v1/logicals?SecureCoreFilter=all'
2025-07-16T00:35:37.932682+00:00 | proton.vpn.session.utils:107 | INFO | API:REQUEST | '/feature/v2/frontend'
2025-07-16T00:35:38.306834+00:00 | proton.vpn.app.gtk.services.reconnector.reconnector:95 | INFO | VPN reconnector enabled.
2025-07-16T00:35:38.803210+00:00 | proton.vpn.app.gtk.controller:147 | INFO | APP.STARTUP:STARTUP_ACTIONS | Running startup actions
2025-07-16T00:35:38.803432+00:00 | proton.vpn.app.gtk.widgets.vpn.vpn_widget:199 | INFO | APP.VPN:WIDGET_READY | VPN widget is ready (load time: 0.87 seconds)
2025-07-16T00:35:38.808547+00:00 | proton.vpn.app.gtk.services.reconnector.reconnector:175 | INFO | Network connectivity was detected.
2025-07-16T00:35:40.215928+00:00 | proton.vpn.session.utils:111 | INFO | API:RESPONSE | '/feature/v2/frontend'
2025-07-16T00:35:40.223744+00:00 | proton.vpn.core.refresher.feature_flags_refresher:73 | INFO | Next feature flag refresh scheduled in 1:34:10.980733
2025-07-16T00:35:40.224490+00:00 | proton.vpn.session.utils:111 | INFO | API:RESPONSE | '/vpn/v2/clientconfig'
2025-07-16T00:35:40.225973+00:00 | proton.vpn.core.refresher.client_config_refresher:74 | INFO | Next client config refresh scheduled in 3:27:34.091542
2025-07-16T00:35:44.986982+00:00 | proton.vpn.session.utils:111 | INFO | API:RESPONSE | '/vpn/v1/logicals?SecureCoreFilter=all'
2025-07-16T00:35:45.743469+00:00 | proton.vpn.core.refresher.server_list_refresher:83 | INFO | Next server list refresh scheduled in 0:14:12.378936
2025-07-16T00:35:46.124508+00:00 | proton.vpn.app.gtk.widgets.vpn.serverlist.serverlist:127 | INFO | Full server list widget update completed in 0.38 seconds.
2025-07-16T00:36:21.756249+00:00 | proton.vpn.app.gtk.widgets.vpn.quick_connect_widget:104 | INFO | UI.TRAY:CONNECT | Connect to fastest server
2025-07-16T00:36:22.069893+00:00 | proton.vpn.core.connection:370 | INFO | CONN.CONNECT:START | Server: US-GA#477 / Domain: node-us-394.protonvpn.net / IP: 89.222.103.5 / OpenVPN Ports: ProtocolPorts(udp=[80, 51820, 4569, 1194, 5060], tcp=[443, 7770, 8443]) / WireGuard Ports: ProtocolPorts(udp=[443, 88, 1224, 51820, 500, 4500], tcp=[443]) / Protocol: openvpn-udp / Backend: None
2025-07-16T00:36:22.071842+00:00 | proton.vpn.core.connection:384 | INFO | Using certificate based authentication for openvpn: True
2025-07-16T00:36:22.072500+00:00 | proton.vpn.core.connection:472 | INFO | CONN:STATE_CHANGED | Connecting
2025-07-16T00:36:23.112317+00:00 | proton.vpn.backend.linux.networkmanager.core.networkmanager:91 | INFO | VPN server REACHABLE.
2025-07-16T00:36:23.181654+00:00 | proton.vpn.app.gtk.utils.exception_handler:257 | CRITICAL | APP:CRASH | Unexpected error.
Traceback (most recent call last):
  File "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/lib/python3.13/concurrent/futures/_base.py", line 449, in result
    return self.__get_result()
           ~~~~~~~~~~~~~~~~~^^
  File "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/lib/python3.13/concurrent/futures/_base.py", line 401, in __get_result
    raise self._exception
  File "/nix/store/qhybcc50i36qi974zs3mqppnb8q6x1hb-python3.13-proton-vpn-api-core-0.42.5/lib/python3.13/site-packages/proton/vpn/core/connection.py", line 394, in connect
    await self._on_connection_event(
        events.Up(events.EventContext(connection=connection))
    )
  File "/nix/store/qhybcc50i36qi974zs3mqppnb8q6x1hb-python3.13-proton-vpn-api-core-0.42.5/lib/python3.13/site-packages/proton/vpn/core/connection.py", line 463, in _on_connection_event
    event = await self._handle_on_event(event)
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/qhybcc50i36qi974zs3mqppnb8q6x1hb-python3.13-proton-vpn-api-core-0.42.5/lib/python3.13/site-packages/proton/vpn/core/connection.py", line 448, in _handle_on_event
    return await self._update_state(new_state)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/qhybcc50i36qi974zs3mqppnb8q6x1hb-python3.13-proton-vpn-api-core-0.42.5/lib/python3.13/site-packages/proton/vpn/core/connection.py", line 485, in _update_state
    new_event = await self._current_state.run_tasks()
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/qhybcc50i36qi974zs3mqppnb8q6x1hb-python3.13-proton-vpn-api-core-0.42.5/lib/python3.13/site-packages/proton/vpn/connection/states.py", line 245, in run_tasks
    await self.context.connection.start()
  File "/nix/store/4cj6xvdg1ac5cdk3ryis6y246fxp559s-python3.13-proton-vpn-network-manager-0.12.14/lib/python3.13/site-packages/proton/vpn/backend/linux/networkmanager/core/networkmanager.py", line 98, in start
    future_connection = self.setup()  # Creates the network manager connection.
  File "/nix/store/4cj6xvdg1ac5cdk3ryis6y246fxp559s-python3.13-proton-vpn-network-manager-0.12.14/lib/python3.13/site-packages/proton/vpn/backend/linux/networkmanager/protocol/openvpn/openvpn.py", line 220, in setup
    self._generate_connection(passphrase)
    ~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^
  File "/nix/store/4cj6xvdg1ac5cdk3ryis6y246fxp559s-python3.13-proton-vpn-network-manager-0.12.14/lib/python3.13/site-packages/proton/vpn/backend/linux/networkmanager/protocol/openvpn/openvpn.py", line 234, in _generate_connection
    self.connection = self._import_vpn_config(vpnconfig)
                      ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^
  File "/nix/store/4cj6xvdg1ac5cdk3ryis6y246fxp559s-python3.13-proton-vpn-network-manager-0.12.14/lib/python3.13/site-packages/proton/vpn/backend/linux/networkmanager/core/networkmanager.py", line 272, in _import_vpn_config
    raise NotImplementedError(
        "Support for given configuration is not implemented"
    )
NotImplementedError: Support for given configuration is not implemented
2025-07-16T00:36:23.442177+00:00 | urllib3.connectionpool:868 | WARNING | Retrying (Retry(total=2, connect=None, read=None, redirect=None, status=None)) after connection broken by 'NameResolutionError("<urllib3.connection.HTTPSConnection object at 0x7fd053345160>: Failed to resolve 'vpn-api.proton.me' ([Errno -2] Name or service not known)")':/core/v4/reports/sentry/api/25/envelope/
2025-07-16T00:36:23.444128+00:00 | urllib3.connectionpool:868 | WARNING | Retrying (Retry(total=1, connect=None, read=None, redirect=None, status=None)) after connection broken by 'NameResolutionError("<urllib3.connection.HTTPSConnection object at 0x7fd05333d310>: Failed to resolve 'vpn-api.proton.me' ([Errno -2] Name or service not known)")':/core/v4/reports/sentry/api/25/envelope/
2025-07-16T00:36:23.445785+00:00 | urllib3.connectionpool:868 | WARNING | Retrying (Retry(total=0, connect=None, read=None, redirect=None, status=None)) after connection broken by 'NameResolutionError("<urllib3.connection.HTTPSConnection object at 0x7fd05333d6d0>: Failed to resolve 'vpn-api.proton.me' ([Errno -2] Name or service not known)")':/core/v4/reports/sentry/api/25/envelope/
2025-07-16T00:36:23.447102+00:00 | sentry_sdk.errors:232 | ERROR | Internal error in sentry_sdk
Traceback (most recent call last):
  File "/nix/store/g5s2xnjrjfrbnq7avljr8922nacm2pvv-python3.13-urllib3-2.4.0/lib/python3.13/site-packages/urllib3/connection.py", line 198, in _new_conn
    sock = connection.create_connection(
        (self._dns_host, self.port),
    ...<2 lines>...
        socket_options=self.socket_options,
    )
  File "/nix/store/g5s2xnjrjfrbnq7avljr8922nacm2pvv-python3.13-urllib3-2.4.0/lib/python3.13/site-packages/urllib3/util/connection.py", line 60, in create_connection
    for res in socket.getaddrinfo(host, port, family, socket.SOCK_STREAM):
               ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/lib/python3.13/socket.py", line 977, in getaddrinfo
    for res in _socket.getaddrinfo(host, port, family, type, proto, flags):
               ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
socket.gaierror: [Errno -2] Name or service not known

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/nix/store/g5s2xnjrjfrbnq7avljr8922nacm2pvv-python3.13-urllib3-2.4.0/lib/python3.13/site-packages/urllib3/connectionpool.py", line 787, in urlopen
    response = self._make_request(
        conn,
    ...<10 lines>...
        **response_kw,
    )
  File "/nix/store/g5s2xnjrjfrbnq7avljr8922nacm2pvv-python3.13-urllib3-2.4.0/lib/python3.13/site-packages/urllib3/connectionpool.py", line 488, in _make_request
    raise new_e
  File "/nix/store/g5s2xnjrjfrbnq7avljr8922nacm2pvv-python3.13-urllib3-2.4.0/lib/python3.13/site-packages/urllib3/connectionpool.py", line 464, in _make_request
    self._validate_conn(conn)
    ~~~~~~~~~~~~~~~~~~~^^^^^^
  File "/nix/store/g5s2xnjrjfrbnq7avljr8922nacm2pvv-python3.13-urllib3-2.4.0/lib/python3.13/site-packages/urllib3/connectionpool.py", line 1093, in _validate_conn
    conn.connect()
    ~~~~~~~~~~~~^^
  File "/nix/store/g5s2xnjrjfrbnq7avljr8922nacm2pvv-python3.13-urllib3-2.4.0/lib/python3.13/site-packages/urllib3/connection.py", line 704, in connect
    self.sock = sock = self._new_conn()
                       ~~~~~~~~~~~~~~^^
  File "/nix/store/g5s2xnjrjfrbnq7avljr8922nacm2pvv-python3.13-urllib3-2.4.0/lib/python3.13/site-packages/urllib3/connection.py", line 205, in _new_conn
    raise NameResolutionError(self.host, self, e) from e
urllib3.exceptions.NameResolutionError: <urllib3.connection.HTTPSConnection object at 0x7fd05333d810>: Failed to resolve 'vpn-api.proton.me' ([Errno -2] Name or service notknown)

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/nix/store/cnw5bxsi6zpd4qhsdsnzmlqlncf1ml0j-python3.13-sentry-sdk-2.25.0/lib/python3.13/site-packages/sentry_sdk/transport.py", line 563, in send_envelope_wrapper
    self._send_envelope(envelope)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^
  File "/nix/store/cnw5bxsi6zpd4qhsdsnzmlqlncf1ml0j-python3.13-sentry-sdk-2.25.0/lib/python3.13/site-packages/sentry_sdk/transport.py", line 497, in _send_envelope
    self._send_request(
    ~~~~~~~~~~~~~~~~~~^
        body.getvalue(),
        ^^^^^^^^^^^^^^^^
    ...<2 lines>...
        envelope=envelope,
        ^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/cnw5bxsi6zpd4qhsdsnzmlqlncf1ml0j-python3.13-sentry-sdk-2.25.0/lib/python3.13/site-packages/sentry_sdk/transport.py", line 349, in _send_request
    response = self._request(
        "POST",
    ...<2 lines>...
        headers,
    )
  File "/nix/store/cnw5bxsi6zpd4qhsdsnzmlqlncf1ml0j-python3.13-sentry-sdk-2.25.0/lib/python3.13/site-packages/sentry_sdk/transport.py", line 713, in _request
    return self._pool.request(
           ~~~~~~~~~~~~~~~~~~^
        method,
        ^^^^^^^
    ...<2 lines>...
        headers=headers,
        ^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/g5s2xnjrjfrbnq7avljr8922nacm2pvv-python3.13-urllib3-2.4.0/lib/python3.13/site-packages/urllib3/_request_methods.py", line 143, in request
    return self.request_encode_body(
           ~~~~~~~~~~~~~~~~~~~~~~~~^
        method, url, fields=fields, headers=headers, **urlopen_kw
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/g5s2xnjrjfrbnq7avljr8922nacm2pvv-python3.13-urllib3-2.4.0/lib/python3.13/site-packages/urllib3/_request_methods.py", line 278, in request_encode_body
    return self.urlopen(method, url, **extra_kw)
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/g5s2xnjrjfrbnq7avljr8922nacm2pvv-python3.13-urllib3-2.4.0/lib/python3.13/site-packages/urllib3/poolmanager.py", line 443, in urlopen
    response = conn.urlopen(method, u.request_uri, **kw)
  File "/nix/store/g5s2xnjrjfrbnq7avljr8922nacm2pvv-python3.13-urllib3-2.4.0/lib/python3.13/site-packages/urllib3/connectionpool.py", line 871, in urlopen
    return self.urlopen(
           ~~~~~~~~~~~~^
        method,
        ^^^^^^^
    ...<13 lines>...
        **response_kw,
        ^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/g5s2xnjrjfrbnq7avljr8922nacm2pvv-python3.13-urllib3-2.4.0/lib/python3.13/site-packages/urllib3/connectionpool.py", line 871, in urlopen
    return self.urlopen(
           ~~~~~~~~~~~~^
        method,
        ^^^^^^^
    ...<13 lines>...
        **response_kw,
        ^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/g5s2xnjrjfrbnq7avljr8922nacm2pvv-python3.13-urllib3-2.4.0/lib/python3.13/site-packages/urllib3/connectionpool.py", line 871, in urlopen
    return self.urlopen(
           ~~~~~~~~~~~~^
        method,
        ^^^^^^^
    ...<13 lines>...
        **response_kw,
        ^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/g5s2xnjrjfrbnq7avljr8922nacm2pvv-python3.13-urllib3-2.4.0/lib/python3.13/site-packages/urllib3/connectionpool.py", line 841, in urlopen
    retries = retries.increment(
        method, url, error=new_e, _pool=self, _stacktrace=sys.exc_info()[2]
    )
  File "/nix/store/g5s2xnjrjfrbnq7avljr8922nacm2pvv-python3.13-urllib3-2.4.0/lib/python3.13/site-packages/urllib3/util/retry.py", line 519, in increment
    raise MaxRetryError(_pool, url, reason) from reason  # type: ignore[arg-type]
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
urllib3.exceptions.MaxRetryError: HTTPSConnectionPool(host='vpn-api.proton.me', port=443): Max retries exceeded with url: /core/v4/reports/sentry/api/25/envelope/ (Caused by NameResolutionError("<urllib3.connection.HTTPSConnection object at 0x7fd05333d810>: Failed to resolve 'vpn-api.proton.me' ([Errno -2] Name or service not known)"))
2025-07-16T00:36:31.318305+00:00 | proton.vpn.app.gtk.widgets.vpn.connection_status_widget:81 | INFO | UI:DISCONNECT | Disconnect from VPN
2025-07-16T00:36:31.318877+00:00 | proton.vpn.core.connection:472 | INFO | CONN:STATE_CHANGED | Disconnecting
2025-07-16T00:36:31.319328+00:00 | proton.vpn.core.connection:472 | INFO | CONN:STATE_CHANGED | Disconnected
2025-07-16T00:36:31.319876+00:00 | proton.vpn.connection.persistence:112 | WARNING | CONN.PERSISTENCE:REMOVE | Connection persistence not found when trying to remove it: /home/vendion/.cache/Proton/VPN/connection/connection_persistence.json
2025-07-16T00:36:31.545852+00:00 | proton.vpn.app.gtk.services.reconnector.reconnector:216 | INFO | VPN connection is disconnected.
2025-07-16T00:36:41.346060+00:00 | proton.vpn.app.gtk.services.reconnector.reconnector:102 | INFO | VPN reconnector disabled.
2025-07-16T00:36:41.347062+00:00 | proton.vpn.connection.states:131 | WARNING | CONN:WARNING | DISCONNECTED state received unexpected event: Down
2025-07-16T00:36:41.348826+00:00 | proton.vpn.core.refresher.vpn_data_refresher:161 | INFO | APP.VPN_DATA_REFRESHER:DISABLE | VPN data refresher service disabled.
```
