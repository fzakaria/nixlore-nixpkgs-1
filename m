From: "maksi-mov" <maksi-mov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anydesk fails to start
Date: Tue, 29 Oct 2024 12:20:56 +0000
Message-ID: <351891.c2444058897@nixpkgs.nixlore.dev>
In-Reply-To: <351891@nixpkgs.nixlore.dev>
References: <351891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351891#issuecomment-2444058897
X-GitHub-Login: maksi-mov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same thing for me. Anydesk window appears when ~/.anydesk folder removed, but disappears after successfully connected to anydesk "signal" server. After that appears and disappears on application start.

Log: .anydesk/anydesk.trace
```
   info 2024-10-29 12:05:09.589         ad   main  99032  99032                                  main - * AnyDesk Linux Startup *
   info 2024-10-29 12:05:09.589         ad   main  99032  99032                                  main - * Version 6.3.2 (linux_release_6.3.2 ce8a944fc6285bd0b9cab526f0b6b88c48447dcf)
   info 2024-10-29 12:05:09.589         ad   main  99032  99032                                  main - * Build 20240403134452
   info 2024-10-29 12:05:09.589         ad   main  99032  99032                                  main - * Prefix ad
   info 2024-10-29 12:05:09.589         ad   main  99032  99032                                  main - * Copyright (C) 2024 AnyDesk Software GmbH *
   info 2024-10-29 12:05:09.589         ad   main  99032  99032                                  main -
   info 2024-10-29 12:05:09.589         ad   main  99032  99032                                  main - Distribution Info: NixOS 24.05 (Uakari)
   info 2024-10-29 12:05:09.589         ad   main  99032  99032                                  main - Found GLib Version: 2.80.
   info 2024-10-29 12:05:09.598         ad   main  99032  99032                       app.common_path - user_data_dir = /home/maksim/.anydesk, logged_in_user_data_dir = /home/maksim/.anydesk, current_home = /home/maksim

   info 2024-10-29 12:05:09.624         ad   main  99032  99032                       app.common_path - initialized user = /home/maksim/.anydesk, system = /home/maksim/.anydesk
   info 2024-10-29 12:05:09.624  local_svc   main  99028  99028    1                  fiber.scheduler - Spawning root fiber 4 'main_relay_conn'.
   info 2024-10-29 12:05:09.624  local_svc   main  99028  99028    1                  fiber.scheduler - Spawning root fiber 5 'tcp_acceptor'.
   info 2024-10-29 12:05:09.624  local_svc   main  99028  99028    1                      app.service - Setting up the listen sockets.
   info 2024-10-29 12:05:09.629  local_svc   main  99028  99028    1                  fiber.scheduler - Spawning root fiber 6.
   info 2024-10-29 12:05:09.629  local_svc   main  99028  99028    1                      app.service - Service startup completed.
   info 2024-10-29 12:05:09.629  local_svc   main  99028  99028    1            app.discovery_manager - Updated Discovery settings: repeat interval (1000), repeat limit (10), buffer interval (5000), port range (3)
   info 2024-10-29 12:05:09.629  local_svc   main  99028  99028    1            app.discovery_manager - Starting Discovery.
   info 2024-10-29 12:05:09.632  local_svc   main  99028  99028    1                   ad.wol_service - Starting WOL service.
   info 2024-10-29 12:05:09.632  local_svc   main  99028  99028    1                  fiber.scheduler - Spawning child fiber 7 'wol_service' (parent: 1).
   info 2024-10-29 12:05:09.632  local_svc   main  99028  99028    1               statistics_service - cid changed - resetting consents for the system.
   info 2024-10-29 12:05:09.633  local_svc   main  99028  99028    1                  fiber.scheduler - Spawning child fiber 8 'invitation_service' (parent: 1).
   info 2024-10-29 12:05:09.633  local_svc   main  99028  99028    1                  fiber.scheduler - Spawning child fiber 9 (parent: 1).
   info 2024-10-29 12:05:09.633  local_svc   main  99028  99028    1                      app.service - Waiting for messages.
   info 2024-10-29 12:05:09.633  local_svc   main  99028  99028    1                      app.service - Process start: 99024 (frontend).
   info 2024-10-29 12:05:09.633  local_svc   main  99028  99028    1           anynet.relay_connector - Short timeouts enabled.
   info 2024-10-29 12:05:09.633  local_svc   main  99028  99028    1                      app.service - Process start: 99032 (control:2586223978).
   info 2024-10-29 12:05:09.633  local_svc   main  99028  99028    3            anynet.connection_mgr - Starting connection manager fiber.
   info 2024-10-29 12:05:09.633  local_svc   main  99028  99028    4           anynet.main_relay_conn - Starting main relay connection.
   info 2024-10-29 12:05:09.633  local_svc   main  99028  99028    4                  fiber.scheduler - Spawning child fiber 10 'relay_connector' (parent: 4 'main_relay_conn').
   info 2024-10-29 12:05:09.633  local_svc   main  99028  99028    5              anynet.tcp_acceptor - Listening on TCP port 7070.
   info 2024-10-29 12:05:09.633  local_svc   main  99028  99028    6                anynet.any_socket - Listen fiber started.
   info 2024-10-29 12:05:09.634  local_svc   main  99028  99028    7                      anynet.conn - Request before connect. Queueing.
   info 2024-10-29 12:05:09.636  local_svc   main  99028  99028   10           anynet.relay_connector - Relay connector started.
   info 2024-10-29 12:05:09.636  local_svc   main  99028  99028   10           anynet.relay_connector - Start proxy search.
warning 2024-10-29 12:05:09.636  local_svc   main  99028  99028   10                base.proxy_finder - Invalid system proxy configuration.
   info 2024-10-29 12:05:09.636  local_svc   main  99028  99028   10           anynet.relay_connector - Connecting to relay relay-9f0f90d7.net.anydesk.com (1/2)
   info 2024-10-29 12:05:09.636  local_svc   main  99028  99028   10           anynet.relay_connector - Skipping connect method connect_proxy_443 (1/6) (no proxy found)
   info 2024-10-29 12:05:09.636  local_svc   main  99028  99028   10           anynet.relay_connector - Skipping connect method connect_proxy_80 (2/6) (no proxy found)
   info 2024-10-29 12:05:09.636  local_svc   main  99028  99028   10           anynet.relay_connector - Skipping connect method socks_proxy_443 (3/6) (no proxy found)
   info 2024-10-29 12:05:09.657         ad   main  99024  99024                       app.common_path - user_data_dir = /home/maksim/.anydesk, logged_in_user_data_dir = /home/maksim/.anydesk, current_home = /home/maksim

   info 2024-10-29 12:05:09.657         ad   main  99024  99024                       app.common_path - initialized user = /home/maksim/.anydesk, system = /home/maksim/.anydesk
   info 2024-10-29 12:05:09.657         ad   main  99024  99024                                  main - Starting frontend process (99024).
   info 2024-10-29 12:05:09.698   frontend   main  99024  99024                           gui.gui_app - DPI scaling: 1.00 / 1.00
   info 2024-10-29 12:05:09.698   frontend   main  99024  99024                           gui.gui_app - Using std-resolution bitmaps.
   info 2024-10-29 12:05:09.698       tray   main  99032  99032                           gui.gui_app - DPI scaling: 1.00 / 1.00
   info 2024-10-29 12:05:09.698       tray   main  99032  99032                           gui.gui_app - Using std-resolution bitmaps.
warning 2024-10-29 12:05:09.719   frontend   main  99024  99024                          account_info - Could not read account info from config.
warning 2024-10-29 12:05:09.719   frontend   main  99024  99024                          account_info - Could not read account info from config.
   info 2024-10-29 12:05:09.719   frontend   main  99024  99024                       base.signal.hub - 16 threads.
warning 2024-10-29 12:05:09.720   frontend   main  99024  99024        base.signal.global.shared_file - open (/var/lib/AccountsService/users/maksim) failed (13): Permission denied
warning 2024-10-29 12:05:09.720   frontend   main  99024  99024                         app.user_info - Could not update user image (An unknown error occurred.). Defaulting.
   info 2024-10-29 12:05:09.720       tray   main  99032  99032                       base.signal.hub - 1 threads.
   info 2024-10-29 12:05:09.720       tray   main  99032  99032                    app.tunnel_ft_comp - Ready.
   info 2024-10-29 12:05:09.722   frontend   timr  99024  99048          base.signal.local.timer_impl - Initialized master timer.
   info 2024-10-29 12:05:09.725       tray   ctrl  99032  99049                      unix_app.control - Control startup.
   info 2024-10-29 12:05:09.725  local_svc   main  99028  99028    1                      app.service - New IPC connection.
   info 2024-10-29 12:05:09.725  local_svc   main  99028  99028    1                  fiber.scheduler - Spawning child fiber 11 'ipc_connection' (parent: 1).
  error 2024-10-29 12:05:09.725       tray   ctrl  99032  99049              base.signal.global.event - Cannot set the subsignal count to a smaller or equal value.
   info 2024-10-29 12:05:09.725  local_svc   main  99028  99028   11                      app.service - Creating an IPC accept socket.
   info 2024-10-29 12:05:09.727  local_svc   main  99028  99028   11                      app.service - Connected to 99032 (control:2586223978).
   info 2024-10-29 12:05:09.727  local_svc   main  99028  99028   11                      app.service - Process login detected.
   info 2024-10-29 12:05:09.727  local_svc   main  99028  99028   11                      app.service - Using existing control (99032).
  error 2024-10-29 12:05:09.727       tray   wrk0  99032  99050              base.prot.packet_factory - Invalid packet received (type=26, 8 bytes).
  error 2024-10-29 12:05:09.727       tray   wrk0  99032  99050                        hub_ipc_socket - IPC packet deserialization failed.
  error 2024-10-29 12:05:09.727       tray   wrk0  99032  99050              base.prot.packet_factory - Invalid packet received (type=111, 4 bytes).
  error 2024-10-29 12:05:09.727       tray   wrk0  99032  99050                        hub_ipc_socket - IPC packet deserialization failed.
   info 2024-10-29 12:05:09.727  local_svc   main  99028  99028   11                  fiber.scheduler - Spawning child fiber 12 'account_adapter' (parent: 11 'ipc_connection').
warning 2024-10-29 12:05:09.727       tray   wrk0  99032  99050                      unix_app.control - Dropping out of date license response.
warning 2024-10-29 12:05:09.727       tray   wrk0  99032  99050        base.signal.global.shared_file - open (/var/lib/AccountsService/users/maksim) failed (13): Permission denied
   info 2024-10-29 12:05:09.741   frontend filetransfer  99024  99058                       base.task_queue - Waiting for commands.
   info 2024-10-29 12:05:09.757   frontend   ctrl  99024  99059                     unix_app.frontend - Frontend startup.
   info 2024-10-29 12:05:09.757   frontend   ctrl  99024  99059                     unix_app.frontend - Logging the frontend in.
   info 2024-10-29 12:05:09.757  local_svc   main  99028  99028    1                      app.service - Process start: 99024 (frontend).
   info 2024-10-29 12:05:09.757  local_svc   main  99028  99028    1                      app.service - New IPC connection.
   info 2024-10-29 12:05:09.757  local_svc   main  99028  99028    1                  fiber.scheduler - Spawning child fiber 13 'ipc_connection' (parent: 1).
   info 2024-10-29 12:05:09.757  local_svc   main  99028  99028   13                      app.service - Creating an IPC accept socket.
   info 2024-10-29 12:05:09.772  local_svc   main  99028  99028   13                      app.service - Connected to 99024 (frontend).
   info 2024-10-29 12:05:09.772  local_svc   main  99028  99028   13                      app.service - Process login detected.
   info 2024-10-29 12:05:09.772  local_svc   main  99028  99028   13                  fiber.scheduler - Spawning child fiber 14 'account_adapter' (parent: 13 'ipc_connection').
warning 2024-10-29 12:05:09.773   frontend   wrk1  99024  99061        base.signal.global.shared_file - open (/var/lib/AccountsService/users/maksim) failed (13): Permission denied
warning 2024-10-29 12:05:09.773   frontend   wrk1  99024  99061                         app.user_info - Could not update user image (An unknown error occurred.). Defaulting.
warning 2024-10-29 12:05:09.793   frontend   ctrl  99024  99059        base.signal.global.shared_file - open (/var/lib/AccountsService/users/maksim) failed (13): Permission denied
warning 2024-10-29 12:05:09.793   frontend   ctrl  99024  99059                         app.user_info - Could not update user image (An unknown error occurred.). Defaulting.
   info 2024-10-29 12:05:09.965  local_svc   main  99028  99028   10           anynet.relay_connector - Using IPv4: 208.115.231.154
   info 2024-10-29 12:05:10.016  local_svc   main  99028  99028   10                  fiber.scheduler - Spawning root fiber 15.
   info 2024-10-29 12:05:10.127  local_svc   main  99028  99028   10           anynet.relay_connector - Cipher: ECDHE-ECDSA-AES256-GCM-SHA384 TLSv1.2 Kx=ECDH Au=ECDSA Enc=AESGCM(256) Mac=AEAD
   info 2024-10-29 12:05:10.127  local_svc   main  99028  99028   10                  fiber.scheduler - Spawning root fiber 16.
   info 2024-10-29 12:05:10.127  local_svc   main  99028  99028   10                        handshake - Using protocol version 3.
   info 2024-10-29 12:05:10.255  local_svc   main  99028  99028                       fiber.scheduler - Fiber 10 'relay_connector' (parent: 4 'main_relay_conn') requested quit of fiber 16.
   info 2024-10-29 12:05:10.255  local_svc   main  99028  99028   16                      fiber.fiber - Received quit.
   info 2024-10-29 12:05:10.255  local_svc   main  99028  99028                       fiber.scheduler - Fiber 16 terminated.
   info 2024-10-29 12:05:10.255  local_svc   main  99028  99028                       fiber.scheduler - Fiber 10 'relay_connector' (parent: 4 'main_relay_conn') requested quit of fiber 15.
   info 2024-10-29 12:05:10.255  local_svc   main  99028  99028   15                      fiber.fiber - Received quit.
   info 2024-10-29 12:05:10.256  local_svc   main  99028  99028                       fiber.scheduler - Fiber 15 terminated.
   info 2024-10-29 12:05:10.256  local_svc   main  99028  99028   10           anynet.relay_connector - Connection terminated: anynet_relay_full
   info 2024-10-29 12:05:10.256  local_svc   main  99028  99028   10           anynet.relay_connector - Received a new server list (10 servers)
   info 2024-10-29 12:05:10.256  local_svc   main  99028  99028   10           anynet.relay_connector - Connecting to relay relay-2826fa6a.net.anydesk.com (1/10)
   info 2024-10-29 12:05:10.256  local_svc   main  99028  99028   10           anynet.relay_connector - Skipping connect method connect_proxy_443 (1/6) (no proxy found)
   info 2024-10-29 12:05:10.256  local_svc   main  99028  99028   10           anynet.relay_connector - Skipping connect method connect_proxy_80 (2/6) (no proxy found)
   info 2024-10-29 12:05:10.256  local_svc   main  99028  99028   10           anynet.relay_connector - Skipping connect method socks_proxy_443 (3/6) (no proxy found)
   info 2024-10-29 12:05:10.422  local_svc   main  99028  99028   10           anynet.relay_connector - Using IPv4: 138.199.27.224
   info 2024-10-29 12:05:10.489  local_svc   main  99028  99028   10                  fiber.scheduler - Spawning root fiber 17.
   info 2024-10-29 12:05:10.631  local_svc   main  99028  99028   10           anynet.relay_connector - Cipher: ECDHE-ECDSA-AES256-GCM-SHA384 TLSv1.2 Kx=ECDH Au=ECDSA Enc=AESGCM(256) Mac=AEAD
   info 2024-10-29 12:05:10.631  local_svc   main  99028  99028   10                  fiber.scheduler - Spawning root fiber 18.
   info 2024-10-29 12:05:10.643  local_svc   main  99028  99028   10                        handshake - Using protocol version 3.
   info 2024-10-29 12:05:10.815  local_svc   main  99028  99028   10           anynet.relay_connector - Connection established.
   info 2024-10-29 12:05:10.815  local_svc   main  99028  99028   10           anynet.relay_connector - Relay connector stopped.
   info 2024-10-29 12:05:10.815  local_svc   main  99028  99028                       fiber.scheduler - Fiber 10 'relay_connector' (parent: 4 'main_relay_conn') terminated.
   info 2024-10-29 12:05:10.817  local_svc   main  99028  99028    4           anynet.main_relay_conn - Network ID: main
   info 2024-10-29 12:05:10.817  local_svc   main  99028  99028    4                anynet.relay_conn - External address: <ip>:54728.
   info 2024-10-29 12:05:10.818  local_svc   main  99028  99028    4           anynet.main_relay_conn - Main relay ID: 2826fa6a
   info 2024-10-29 12:05:10.818  local_svc   main  99028  99028    4           anynet.main_relay_conn - Detected 4 new networks.
   info 2024-10-29 12:05:10.819  local_svc   main  99028  99028    9          relay_connector_anydesk - AnyNet connection established.
  error 2024-10-29 12:05:10.819  local_svc   main  99028  99028    2          license_service_adapter - Unhandled message. (license_msg_t)
  error 2024-10-29 12:05:10.819  local_svc   main  99028  99028    2          license_service_adapter - Unhandled message. (connect_msg_t)
  error 2024-10-29 12:05:10.819  local_svc   main  99028  99028    2          license_service_adapter - Unhandled message. (user_data_msg_t)
   info 2024-10-29 12:05:10.819  local_svc   main  99028  99028    3            anynet.connection_mgr - Main relay connection established.
   info 2024-10-29 12:05:10.819  local_svc   main  99028  99028    3            anynet.connection_mgr - New user data. Client-ID: <id>.
warning 2024-10-29 12:05:10.819  local_svc   main  99028  99028    4                      anynet.conn - Could not send login token. unavailable (66).
   info 2024-10-29 12:05:10.924       tray   wrk0  99032  99050                      unix_app.control - Received new license info. (free-1, 31)
   info 2024-10-29 12:05:10.956  local_svc   main  99028  99028    1                    app.discovery - Starting.
   info 2024-10-29 12:05:10.956  local_svc   main  99028  99028    1                  fiber.scheduler - Spawning root fiber 19 'discovery'.
   info 2024-10-29 12:05:10.956  local_svc   main  99028  99028    1                      app.service - License backend service status changed (0->1)
   info 2024-10-29 12:05:10.956  local_svc   main  99028  99028   19                    app.discovery - Current Discovery revision: 0
   info 2024-10-29 12:05:10.956  local_svc   main  99028  99028   19                    app.discovery - Joined multicast group 239.255.102.18:50001.
   info 2024-10-29 12:05:10.956  local_svc   main  99028  99028   19                    app.discovery - Bound to port: 50001
   info 2024-10-29 12:05:10.956  local_svc   main  99028  99028   19                anynet.udp_socket - Multicast loop option set to 0
   info 2024-10-29 12:05:10.960  local_svc   main  99028  99028   19                    app.discovery - Discovery fiber started.
warning 2024-10-29 12:05:11.586  local_svc   main  99028  99028                   fiber.ipc_namespace - Zombie process detected (99024). Fixing the state.
warning 2024-10-29 12:05:11.586  local_svc   main  99028  99028                   fiber.ipc_namespace - Zombie process detected (99024). Fixing the state.
   info 2024-10-29 12:05:11.586  local_svc   main  99028  99028    1                      app.service - Process stop: 99024.
   info 2024-10-29 12:05:11.586  local_svc   main  99028  99028    1           anynet.relay_connector - Short timeouts disabled.
   info 2024-10-29 12:05:11.586  local_svc   main  99028  99028    1                      app.service - Process stop: 99024.
   info 2024-10-29 12:05:11.586  local_svc   main  99028  99028   13                      app.service - IPC socket closed.
   info 2024-10-29 12:05:11.586  local_svc   main  99028  99028                       fiber.scheduler - Fiber 13 'ipc_connection' (parent: 1) requested quit of fiber 14 'account_adapter' (parent: 13 'ipc_connection').
   info 2024-10-29 12:05:11.586  local_svc   main  99028  99028   14                      fiber.fiber - Received quit.
   info 2024-10-29 12:05:11.586  local_svc   main  99028  99028                       fiber.scheduler - Fiber 14 'account_adapter' (parent: 13 'ipc_connection') terminated.
   info 2024-10-29 12:05:11.586  local_svc   main  99028  99028   13                      app.service - Fiber exit (ipc).
   info 2024-10-29 12:05:11.586  local_svc   main  99028  99028                       fiber.scheduler - Fiber 13 'ipc_connection' (parent: 1) terminated.
   info 2024-10-29 12:05:21.591  local_svc   main  99028  99028    1                      app.service - Initiating auto-shutdown.
   info 2024-10-29 12:05:21.591  local_svc   main  99028  99028                       fiber.scheduler - Fiber 1 requested quit of fiber 2 'license_adapter' (parent: 1).
   info 2024-10-29 12:05:21.591  local_svc   main  99028  99028    2                      fiber.fiber - Received quit.
   info 2024-10-29 12:05:21.591  local_svc   main  99028  99028                       fiber.scheduler - Fiber 2 'license_adapter' (parent: 1) terminated.
   info 2024-10-29 12:05:21.592  local_svc   main  99028  99028    1                      app.service - Service shutdown.
   info 2024-10-29 12:05:21.592  local_svc   main  99028  99028                       fiber.scheduler - Fiber 1 requested quit of fiber 7 'wol_service' (parent: 1).
   info 2024-10-29 12:05:21.592  local_svc   main  99028  99028    7                      fiber.fiber - Received quit.
   info 2024-10-29 12:05:21.592  local_svc   main  99028  99028                       fiber.scheduler - Fiber 7 'wol_service' (parent: 1) terminated.
   info 2024-10-29 12:05:21.592  local_svc   main  99028  99028                       fiber.scheduler - Fiber 1 requested quit of fiber 8 'invitation_service' (parent: 1).
   info 2024-10-29 12:05:21.592  local_svc   main  99028  99028    8                      fiber.fiber - Received quit.
   info 2024-10-29 12:05:21.592  local_svc   main  99028  99028                       fiber.scheduler - Fiber 8 'invitation_service' (parent: 1) terminated.
   info 2024-10-29 12:05:21.592  local_svc   main  99028  99028                       fiber.scheduler - Fiber 1 requested quit of fiber 9 (parent: 1).
   info 2024-10-29 12:05:21.592  local_svc   main  99028  99028                       fiber.scheduler - Fiber 9 (parent: 1) terminated.
   info 2024-10-29 12:05:21.592  local_svc   main  99028  99028                       fiber.scheduler - Fiber 1 requested quit of fiber 11 'ipc_connection' (parent: 1).
   info 2024-10-29 12:05:21.592  local_svc   main  99028  99028                       fiber.scheduler - Fiber 11 'ipc_connection' (parent: 1) requested quit of fiber 12 'account_adapter' (parent: 11 'ipc_connection').
   info 2024-10-29 12:05:21.592  local_svc   main  99028  99028   12                      fiber.fiber - Received quit.
   info 2024-10-29 12:05:21.592  local_svc   main  99028  99028                       fiber.scheduler - Fiber 12 'account_adapter' (parent: 11 'ipc_connection') terminated.
   info 2024-10-29 12:05:21.592  local_svc   main  99028  99028   11                      app.service - Fiber exit (ipc).
   info 2024-10-29 12:05:21.592  local_svc   main  99028  99028                       fiber.scheduler - Fiber 11 'ipc_connection' (parent: 1) terminated.
   info 2024-10-29 12:05:21.592  local_svc   main  99028  99028                       fiber.scheduler - Fiber 1 requested quit of fiber 6.
   info 2024-10-29 12:05:21.592  local_svc   main  99028  99028    6                anynet.any_socket - Listen fiber stopped.
   info 2024-10-29 12:05:21.592  local_svc   main  99028  99028                       fiber.scheduler - Fiber 6 terminated.
  error 2024-10-29 12:05:21.592       tray   wrk0  99032  99050                      unix_app.control - Service connection lost.
   info 2024-10-29 12:05:21.592  local_svc   main  99028  99028    1            anynet.connection_mgr - Connection manager shutdown.
   info 2024-10-29 12:05:21.592  local_svc   main  99028  99028                       fiber.scheduler - Fiber 1 requested quit of fiber 4 'main_relay_conn'.
   info 2024-10-29 12:05:21.592  local_svc   main  99028  99028    4           anynet.main_relay_conn - Main relay connection closed.
   info 2024-10-29 12:05:21.592       tray   ctrl  99032  99049                      unix_app.control - Control stop.
   info 2024-10-29 12:05:21.593       tray   ctrl  99032  99049                    app.tunnel_ft_comp - Stopping file component.
   info 2024-10-29 12:05:21.593  local_svc   main  99028  99028    4            anynet.connection_mgr - Forcing cleanup.
   info 2024-10-29 12:05:21.593  local_svc   main  99028  99028                       fiber.scheduler - Fiber 4 'main_relay_conn' requested quit of fiber 18.
   info 2024-10-29 12:05:21.593  local_svc   main  99028  99028   18                      fiber.fiber - Received quit.
   info 2024-10-29 12:05:21.593  local_svc   main  99028  99028                       fiber.scheduler - Fiber 18 terminated.
   info 2024-10-29 12:05:21.593       tray   main  99032  99032                      unix_app.control - Got quit signal.
   info 2024-10-29 12:05:21.593  local_svc   main  99028  99028    3            anynet.connection_mgr - Main relay connection failed (result_quit).
   info 2024-10-29 12:05:21.593  local_svc   main  99028  99028                       fiber.scheduler - Fiber 4 'main_relay_conn' requested quit of fiber 17.
   info 2024-10-29 12:05:21.593  local_svc   main  99028  99028   17                      fiber.fiber - Received quit.
   info 2024-10-29 12:05:21.593  local_svc   main  99028  99028                       fiber.scheduler - Fiber 17 terminated.
   info 2024-10-29 12:05:21.596  local_svc   main  99028  99028                       fiber.scheduler - Fiber 4 'main_relay_conn' terminated.
   info 2024-10-29 12:05:21.596  local_svc   main  99028  99028                       fiber.scheduler - Fiber 1 requested quit of fiber 3 'connection_mgr'.
   info 2024-10-29 12:05:21.596  local_svc   main  99028  99028    3            anynet.connection_mgr - Connection manager fiber quit.
   info 2024-10-29 12:05:21.596  local_svc   main  99028  99028                       fiber.scheduler - Fiber 3 'connection_mgr' terminated.
   info 2024-10-29 12:05:21.596  local_svc   main  99028  99028                       fiber.scheduler - Fiber 1 requested quit of fiber 5 'tcp_acceptor'.
   info 2024-10-29 12:05:21.596  local_svc   main  99028  99028    5              anynet.tcp_acceptor - Received quit.
   info 2024-10-29 12:05:21.596  local_svc   main  99028  99028                       fiber.scheduler - Fiber 5 'tcp_acceptor' terminated.
   info 2024-10-29 12:05:21.739       tray   ctrl  99032  99049                      unix_app.control - Control stop.
   info 2024-10-29 12:05:21.739       tray   ctrl  99032  99049                    app.tunnel_ft_comp - Stopping file component.
   info 2024-10-29 12:05:21.739       tray   ctrl  99032  99049                       base.signal.hub - Control quit.
   info 2024-10-29 12:05:21.739       tray   main  99032  99032                    app.tunnel_ft_comp - Terminated.
   info 2024-10-29 12:05:21.739       tray   main  99032  99032              base.prot.job_dispatcher - 0 undelivered packets.
   info 2024-10-29 12:05:21.741       tray   main  99032  99032                                  main - Exiting normally.
   info 2024-10-29 12:05:23.598  local_svc   main  99028  99028    1                  fiber.scheduler - Quitting scheduler (0).
   info 2024-10-29 12:05:23.598  local_svc   main  99028  99028                       fiber.scheduler - Fiber 1 terminated.
   info 2024-10-29 12:05:23.598  local_svc   main  99028  99028                       fiber.scheduler - Quitting all fibers.
   info 2024-10-29 12:05:23.598  local_svc   main  99028  99028   19                    app.discovery - Left multicast group 239.255.102.18:50001.
   info 2024-10-29 12:05:23.598  local_svc   main  99028  99028   19                    app.discovery - Discovery fiber stopped.
   info 2024-10-29 12:05:23.598  local_svc   main  99028  99028                       fiber.scheduler - Fiber 19 'discovery' terminated.
   info 2024-10-29 12:05:23.598  local_svc   main  99028  99028                       fiber.scheduler - All fibers terminated.
   info 2024-10-29 12:05:23.598  local_svc   main  99028  99028                       fiber.scheduler - Scheduler stopped (0).
   info 2024-10-29 12:05:23.599  local_svc   main  99028  99028                                  main - Exiting normally.
```
