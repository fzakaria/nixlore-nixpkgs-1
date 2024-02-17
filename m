From: "NikolayTach" <NikolayTach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kerberos_server: use krb format generator, plus misc cleanup
Date: Sat, 17 Feb 2024 10:59:09 +0000
Message-ID: <287611.c1949936148@nixpkgs.nixlore.dev>
In-Reply-To: <287611@nixpkgs.nixlore.dev>
References: <287611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287611#issuecomment-1949936148
X-GitHub-Login: NikolayTach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well it's part of the MySQL RDB error running log thought issue it on that specific platform. Check out the issue [#93101](https://bugs.mysql.com/bug.php?id=93101) MYSQL repo.
```
2024-01-14T04:46:08.662494Z 0 [Warning] [MY-010918] [Server] 'default_authentication_plugin' is deprecated and will be removed in a future release. Please use authentication_policy instead. (sql_authentication.cc:1330)
2024-01-14T04:46:08.662505Z 0 [Note] [MY-010949] [Server] Basedir set to /rdsdbbin/oscar-8.0.mysql_aurora.3.04.1.0.40426.0/. (mysqld.cc:5959)
2024-01-14T04:46:08.662517Z 0 [System] [MY-010116] [Server] /rdsdbbin/oscar/bin/mysqld (mysqld 8.0.28) starting as process 260 (mysqld.cc:5965)
2024-01-14T04:46:08.665615Z 0 [Warning] [MY-010161] [Server] You need to use --log-bin to make --log-replica-updates work. (mysqld.cc:7163)
2024-01-14T04:46:08.668139Z 0 [Note] [MY-010747] [Server] Plugin 'FEDERATED' is disabled. (sql_plugin.cc:3604)
240114  4:46:08 server_audit: Audit STARTED.
Found DAS config file, trying to load DAS switcher from DAS config file.
2024-01-14 04:46:08 70369477602720:[DAS][INFO]: Calculated persistence threads 4
aurora_enable_das:0
240114  4:46:08 server_audit: server_audit_incl_users set to ''.
240114  4:46:08 server_audit: server_audit_excl_users set to ''.
2024-01-14T04:46:08.669763Z 1 [System] [MY-013576] [InnoDB] InnoDB initialization has started. (ha_innodb.cc:13611)
2024-01-14T04:46:08.669821Z 1 [Note] [MY-013547] [InnoDB] Atomic write disabled (ha_innodb.cc:13635)
2024-01-14T04:46:08.669869Z 1 [Note] [MY-012932] [InnoDB] PUNCH HOLE support available (srv0start.cc:2368)
2024-01-14T04:46:08.669890Z 1 [Note] [MY-012944] [InnoDB] Uses event mutexes (srv0start.cc:2412)
2024-01-14T04:46:08.669906Z 1 [Note] [MY-012945] [InnoDB] GCC builtin __atomic_thread_fence() is used for memory barrier (srv0start.cc:2413)
2024-01-14T04:46:08.669935Z 1 [Note] [MY-012948] [InnoDB] Compressed tables use zlib 1.2.13 (srv0start.cc:2431)
2024-01-14T04:46:08.672212Z 1 [Note] [MY-013251] [InnoDB] Number of pools: 1 (ut0pool.h:281)
2024-01-14T04:46:08.672289Z 1 [Note] [MY-012951] [InnoDB] Using hardware accelerated crc32 and polynomial multiplication. (srv0start.cc:2463)
2024-01-14T04:46:08.672564Z 1 [Note] [MY-012203] [InnoDB] Directories to scan './' (srv0start.cc:2501)
2024-01-14T04:46:08.673555Z 1 [Note] [MY-012955] [InnoDB] Initializing buffer pool, total size = 42.859375G, instances = 8, chunk size =5.357422G  (srv0start.cc:2598)
2024-01-14T04:46:10.072161Z 1 [Note] [MY-012957] [InnoDB] Completed initialization of buffer pool (srv0start.cc:2903)
2024-01-14T04:46:10.210684Z 1 [Note] [MY-013252] [InnoDB] Using undo tablespace './undo_001'. (srv0start.cc:1272)
2024-01-14T04:46:10.211731Z 1 [Note] [MY-013252] [InnoDB] Using undo tablespace './undo_002'. (srv0start.cc:1272)
2024-01-14T04:46:10.213024Z 1 [Note] [MY-012910] [InnoDB] Opened 2 existing undo tablespaces. (srv0start.cc:1334)
2024-01-14T04:46:10.213104Z 1 [Note] [MY-011980] [InnoDB] GTID recovery trx_no: 3647469 (clone0repl.h:140)
2024-01-14T04:46:10.214676Z 1 [Note] [MY-013776] [InnoDB] Parallel initialization of rseg complete (trx0rseg.cc:638)
2024-01-14T04:46:10.214700Z 1 [Note] [MY-013777] [InnoDB] Time taken to initialize rseg using 4 thread: 1609 ms. (trx0sys.cc:559)
2024-01-14T04:46:10.214828Z 1 [Note] [MY-012255] [InnoDB] Removed temporary tablespace data file: "ibtmp1" (fsp0space.cc:112)
2024-01-14T04:46:10.214851Z 1 [Note] [MY-012923] [InnoDB] Creating shared tablespace for temporary tables (srv0start.cc:1935)
2024-01-14T04:46:10.219202Z 1 [Note] [MY-012265] [InnoDB] Setting file './ibtmp1' size to 12 MB. Physically writing the file full; Please wait ... (fsp0sysspace.cc:393)
2024-01-14T04:46:10.221089Z 1 [Note] [MY-012266] [InnoDB] File './ibtmp1' size is now 12 MB. (fsp0sysspace.cc:405)
2024-01-14T04:46:10.268133Z 1 [Note] [MY-013018] [InnoDB] Created 128 and tracked 128 new rollback segment(s) in the temporary tablespace. 128 are now active. (trx0rseg.cc:990)
2024-01-14T04:46:10.278798Z 1 [System] [MY-013577] [InnoDB] InnoDB initialization has ended. (ha_innodb.cc:13748)
2024-01-14T04:46:10.282463Z 1 [Note] [MY-011089] [Server] Data dictionary restarting version '80023'. (bootstrapper.cc:1222)
2024-01-14T04:46:10.360692Z 1 [Note] [MY-012357] [InnoDB] Reading DD tablespace files (ha_innodb.cc:4125)
2024-01-14T04:46:10.392391Z 1 [Note] [MY-010006] [Server] Using data dictionary with version '80023'. (bootstrapper.cc:977)
2024-01-14T04:46:10.397302Z 0 [Note] [MY-010990] [Server] Resource group feature shall not be available. Incompatible thread handling option. (resource_group_mgr.h:132)
2024-01-14T04:46:10.425129Z 0 [Note] [MY-012487] [InnoDB] DDL log recovery : begin (log0ddl.cc:1952)
2024-01-14T04:46:10.425166Z 0 [Note] [MY-012488] [InnoDB] DDL log recovery : end (log0ddl.cc:1962)
2024-01-14 04:46:10.431 70369477602720 [PROGRESS_INDICATOR IN OSCAR_READ_GTID_EXECUTED]     1 th PAGE_READ
2024-01-14T04:46:10.431285Z 0 [Note] [MY-010303] [Server] Skipping generation of SSL certificates as options related to SSL are specified. (sql_authentication.cc:5654)
2024-01-14T04:46:10.431957Z 0 [Warning] [MY-013414] [Server] Server SSL certificate doesn't verify: unable to get issuer certificate (ssl_acceptor_context_data.cc:156)
2024-01-14T04:46:10.432089Z 0 [System] [MY-013602] [Server] Channel mysql_main configured to support TLS. Encrypted connections are now supported for this channel. (ssl_acceptor_context_operator.cc:88)
2024-01-14T04:46:10.432116Z 0 [Note] [MY-010308] [Server] Skipping generation of RSA key pair through --sha256_password_auto_generate_rsa_keys as key files are present in data directory. (sql_authentication.cc:5745)
2024-01-14T04:46:10.432132Z 0 [Note] [MY-010308] [Server] Skipping generation of RSA key pair through --caching_sha2_password_auto_generate_rsa_keys as key files are present in data directory. (sql_authentication.cc:5745)
2024-01-14T04:46:10.432623Z 0 [Note] [MY-010252] [Server] Server hostname (bind-address): '::ffff:127.0.0.1'; port: 3306 (socket_connection.cc:378)
2024-01-14T04:46:10.432651Z 0 [Note] [MY-010264] [Server]   - '::ffff:127.0.0.1' resolves to '::ffff:127.0.0.1'; (socket_connection.cc:492)
2024-01-14T04:46:10.432824Z 0 [Note] [MY-010251] [Server] Server socket created on IP: '::ffff:127.0.0.1'. (socket_connection.cc:340)
2024-01-14T04:46:10.437737Z 0 [Warning] [MY-000067] [Server] unknown variable 'loose_authentication_kerberos_service_key_tab=/rdsdbdata/activedirectory/keytab'.
2024-01-14T04:46:10.437757Z 0 [Warning] [MY-000067] [Server] unknown variable 'loose_authentication_kerberos_caseins_cmp=0'.
2024-01-14T04:46:10.437770Z 0 [Warning] [MY-000067] [Server] unknown variable 'loose_authentication_kerberos_service_principal=mysql/database-1-instance-1-us-west-1a.czsmygueafao.us-west-1.rds.amazonaws.com'.
2024-01-14T04:46:10.437780Z 0 [Warning] [MY-000067] [Server] unknown variable 'loose_innodb_trx_commit_allow_data_loss=0'.
2024-01-14T04:46:10.437793Z 0 [Warning] [MY-000067] [Server] unknown variable 'loose_eit_enabled=1'.
2024-01-14T04:46:10.437802Z 0 [Warning] [MY-000067] [Server] unknown variable 'loose_rpc_v2_enabled=1'.
2024-01-14T04:46:10.437811Z 0 [Warning] [MY-000067] [Server] unknown variable 'loose-validate_password=OFF'.
2024-01-14T04:46:10.469110Z 5 [Note] [MY-010051] [Server] Event Scheduler: scheduler thread started with id 5 (event_scheduler.cc:561)
2024-01-14T04:46:10.470114Z 0 [System] [MY-010931] [Server] /rdsdbbin/oscar/bin/mysqld: ready for connections. Version: '8.0.28'  socket: '/tmp/mysql.sock'  port: 3306  Source distribution.
2024-01-14T04:46:30.314108Z 9 [Note] [MY-010914] [Server] Aborted connection 9 to db: 'unconnected' user: 'rdsadmin' host: 'localhost' (Got an error reading communication packets). (sql_connect.cc:828)
2024-01-21T05:03:13.689031Z 0 [Warning] [MY-010918] [Server] 'default_authentication_plugin' is deprecated and will be removed in a future release. Please use authentication_policy instead. (sql_authentication.cc:1330)
2024-01-21T05:03:13.689042Z 0 [Note] [MY-010949] [Server] Basedir set to /rdsdbbin/oscar-8.0.mysql_aurora.3.04.1.0.40426.0/. (mysqld.cc:5959)
2024-01-21T05:03:13.689054Z 0 [System] [MY-010116] [Server] /rdsdbbin/oscar/bin/mysqld (mysqld 8.0.28) starting as process 260 (mysqld.cc:5965)
2024-01-21T05:03:13.692112Z 0 [Warning] [MY-010161] [Server] You need to use --log-bin to make --log-replica-updates work. (mysqld.cc:7163)
2024-01-21T05:03:13.694575Z 0 [Note] [MY-010747] [Server] Plugin 'FEDERATED' is disabled. (sql_plugin.cc:3604)
240121  5:03:13 server_audit: Audit STARTED.
Found DAS config file, trying to load DAS switcher from DAS config file.
2024-01-21 05:03:13 70369034087840:[DAS][INFO]: Calculated persistence threads 4
aurora_enable_das:0
240121  5:03:13 server_audit: server_audit_incl_users set to ''.
240121  5:03:13 server_audit: server_audit_excl_users set to ''.
2024-01-21T05:03:13.696201Z 1 [System] [MY-013576] [InnoDB] InnoDB initialization has started. (ha_innodb.cc:13611)
2024-01-21T05:03:13.696258Z 1 [Note] [MY-013547] [InnoDB] Atomic write disabled (ha_innodb.cc:13635)
2024-01-21T05:03:13.696305Z 1 [Note] [MY-012932] [InnoDB] PUNCH HOLE support available (srv0start.cc:2368)
2024-01-21T05:03:13.696328Z 1 [Note] [MY-012944] [InnoDB] Uses event mutexes (srv0start.cc:2412)
2024-01-21T05:03:13.696344Z 1 [Note] [MY-012945] [InnoDB] GCC builtin __atomic_thread_fence() is used for memory barrier (srv0start.cc:2413)
2024-01-21T05:03:13.696374Z 1 [Note] [MY-012948] [InnoDB] Compressed tables use zlib 1.2.13 (srv0start.cc:2431)
2024-01-21T05:03:13.698564Z 1 [Note] [MY-013251] [InnoDB] Number of pools: 1 (ut0pool.h:281)
2024-01-21T05:03:13.698638Z 1 [Note] [MY-012951] [InnoDB] Using hardware accelerated crc32 and polynomial multiplication. (srv0start.cc:2463)
2024-01-21T05:03:13.698904Z 1 [Note] [MY-012203] [InnoDB] Directories to scan './' (srv0start.cc:2501)
2024-01-21T05:03:13.700060Z 1 [Note] [MY-012955] [InnoDB] Initializing buffer pool, total size = 42.859375G, instances = 8, chunk size =5.357422G  (srv0start.cc:2598)
2024-01-21T05:03:16.959015Z 1 [Note] [MY-012957] [InnoDB] Completed initialization of buffer pool (srv0start.cc:2903)
2024-01-21T05:03:17.156597Z 1 [Note] [MY-013252] [InnoDB] Using undo tablespace './undo_001'. (srv0start.cc:1272)
2024-01-21T05:03:17.157412Z 1 [Note] [MY-013252] [InnoDB] Using undo tablespace './undo_002'. (srv0start.cc:1272)
2024-01-21T05:03:17.159604Z 1 [Note] [MY-012910] [InnoDB] Opened 2 existing undo tablespaces. (srv0start.cc:1334)
2024-01-21T05:03:17.159686Z 1 [Note] [MY-011980] [InnoDB] GTID recovery trx_no: 3834280 (clone0repl.h:140)
2024-01-21T05:03:17.907502Z 1 [Note] [MY-013776] [InnoDB] Parallel initialization of rseg complete (trx0rseg.cc:638)
2024-01-21T05:03:17.907545Z 1 [Note] [MY-013777] [InnoDB] Time taken to initialize rseg using 4 thread: 747871 ms. (trx0sys.cc:559)
2024-01-21T05:03:17.907692Z 1 [Note] [MY-012255] [InnoDB] Removed temporary tablespace data file: "ibtmp1" (fsp0space.cc:112)
2024-01-21T05:03:17.907713Z 1 [Note] [MY-012923] [InnoDB] Creating shared tablespace for temporary tables (srv0start.cc:1935)
2024-01-21T05:03:17.912027Z 1 [Note] [MY-012265] [InnoDB] Setting file './ibtmp1' size to 12 MB. Physically writing the file full; Please wait ... (fsp0sysspace.cc:393)
2024-01-21T05:03:17.913922Z 1 [Note] [MY-012266] [InnoDB] File './ibtmp1' size is now 12 MB. (fsp0sysspace.cc:405)
2024-01-21T05:03:17.960722Z 1 [Note] [MY-013018] [InnoDB] Created 128 and tracked 128 new rollback segment(s) in the temporary tablespace. 128 are now active. (trx0rseg.cc:990)
2024-01-21T05:03:17.974601Z 1 [System] [MY-013577] [InnoDB] InnoDB initialization has ended. (ha_innodb.cc:13748)
2024-01-21T05:03:18.003929Z 1 [Note] [MY-011089] [Server] Data dictionary restarting version '80023'. (bootstrapper.cc:1222)
2024-01-21T05:03:18.278224Z 1 [Note] [MY-012357] [InnoDB] Reading DD tablespace files (ha_innodb.cc:4125)
2024-01-21T05:03:18.373708Z 1 [Note] [MY-010006] [Server] Using data dictionary with version '80023'. (bootstrapper.cc:977)
2024-01-21T05:03:18.391973Z 0 [Note] [MY-010990] [Server] Resource group feature shall not be available. Incompatible thread handling option. (resource_group_mgr.h:132)
2024-01-21T05:03:18.460111Z 0 [Note] [MY-012487] [InnoDB] DDL log recovery : begin (log0ddl.cc:1952)
2024-01-21T05:03:18.461953Z 0 [Note] [MY-012488] [InnoDB] DDL log recovery : end (log0ddl.cc:1962)
2024-01-21 05:03:18.477 704176560536322024-01-21T05:03:18.477591Z 0 [Note] [MY-012922] [InnoDB] Waiting for purge to start (srv0start.cc:1760)
2024-01-21 05:03:18.530 70369034087840 [PROGRESS_INDICATOR IN OSCAR_READ_GTID_EXECUTED]     1 th PAGE_READ
2024-01-21T05:03:18.530563Z 0 [Note] [MY-010303] [Server] Skipping generation of SSL certificates as options related to SSL are specified. (sql_authentication.cc:5654)
2024-01-21T05:03:18.531282Z 0 [Warning] [MY-013414] [Server] Server SSL certificate doesn't verify: unable to get issuer certificate (ssl_acceptor_context_data.cc:156)
2024-01-21T05:03:18.531408Z 0 [System] [MY-013602] [Server] Channel mysql_main configured to support TLS. Encrypted connections are now supported for this channel. (ssl_acceptor_context_operator.cc:88)
2024-01-21T05:03:18.675763Z 0 [Note] [MY-010309] [Server] Auto generated RSA key files through --sha256_password_auto_generate_rsa_keys are placed in data directory. (sql_authentication.cc:5758)
2024-01-21T05:03:18.675794Z 0 [Note] [MY-010308] [Server] Skipping generation of RSA key pair through --caching_sha2_password_auto_generate_rsa_keys as key files are present in data directory. (sql_authentication.cc:5745)
2024-01-21T05:03:18.676293Z 0 [Note] [MY-010252] [Server] Server hostname (bind-address): '*'; port: 3306 (socket_connection.cc:378)
2024-01-21T05:03:18.676344Z 0 [Note] [MY-010253] [Server] IPv6 is available. (socket_connection.cc:429)
2024-01-21T05:03:18.676367Z 0 [Note] [MY-010264] [Server]   - '::' resolves to '::'; (socket_connection.cc:492)
2024-01-21T05:03:18.676542Z 0 [Note] [MY-010251] [Server] Server socket created on IP: '::'. (socket_connection.cc:340)
2024-01-21T05:03:18.687828Z 0 [Warning] [MY-000067] [Server] unknown variable 'loose_authentication_kerberos_service_key_tab=/rdsdbdata/activedirectory/keytab'.
2024-01-21T05:03:18.687857Z 0 [Warning] [MY-000067] [Server] unknown variable 'loose_authentication_kerberos_caseins_cmp=0'.
2024-01-21T05:03:18.687871Z 0 [Warning] [MY-000067] [Server] unknown variable 'loose_authentication_kerberos_service_principal=mysql/database-1-instance-1-us-west-1a.czsmygueafao.us-west-1.rds.amazonaws.com'.
2024-01-21T05:03:18.687882Z 0 [Warning] [MY-000067] [Server] unknown variable 'loose_innodb_trx_commit_allow_data_loss=0'.
2024-01-21T05:03:18.687891Z 0 [Warning] [MY-000067] [Server] unknown variable 'loose_eit_enabled=1'.
2024-01-21T05:03:18.687901Z 0 [Warning] [MY-000067] [Server] unknown variable 'loose_rpc_v2_enabled=1'.
2024-01-21T05:03:18.784840Z 5 [Note] [MY-010051] [Server] Event Scheduler: scheduler thread started with id 5 (event_scheduler.cc:561)
2024-01-21T05:03:18.786001Z 0 [System] [MY-010931] [Server] /rdsdbbin/oscar/bin/mysqld: ready for connections. Version: '8.0.28'  socket: '/tmp/mysql.sock'  port: 3306  Source distribution.```
