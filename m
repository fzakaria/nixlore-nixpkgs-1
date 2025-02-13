From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/services.mysql: fix wait for galera cluster sync to be done
Date: Thu, 13 Feb 2025 22:34:45 +0000
Message-ID: <381333.c2657851629@nixpkgs.nixlore.dev>
In-Reply-To: <381333@nixpkgs.nixlore.dev>
References: <381333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381333#issuecomment-2657851629
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

log of that this patch is successfull (esp. look for the `mysql-post-start` msgs):
```
Feb 13 23:16:49 DB_1 mysql-start[20324]: /nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mysqld: Deprecated program name. It will be removed in a future release, use '/nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mariadbd' instead
Feb 13 23:16:49 DB_1 mysql-start[20324]: 2025-02-13 23:16:49 0 [Note] slave_connections_needed_for_purge changed to 0 because of Galera. Change it to 1 or higher if this Galera node is also Master in a normal replication setup
Feb 13 23:16:49 DB_1 mysql-start[20324]: 2025-02-13 23:16:49 0 [Note] Starting MariaDB 11.4.5-MariaDB source revision 0771110266ff5c04216af4bf1243c65f8c67ccf4 server_uid bolBLbKQVh77nTIdqo+pYZYo76E= as process 20324
Feb 13 23:16:49 DB_1 mysql-start[20324]: 2025-02-13 23:16:49 0 [Note] WSREP: Loading provider /nix/store/5p5mjz9qi7wxvj10xymffc001v7c3yhx-mariadb-galera-26.4.20/lib/galera/libgalera_smm.so initial position: 00000000-0000-0000-0000-000000000000:-1
Feb 13 23:16:49 DB_1 mysql-start[20324]: 2025-02-13 23:16:49 0 [Note] WSREP: wsrep_load(): loading provider library '/nix/store/5p5mjz9qi7wxvj10xymffc001v7c3yhx-mariadb-galera-26.4.20/lib/galera/libgalera_smm.so'
Feb 13 23:16:49 DB_1 mysql-start[20324]: 2025-02-13 23:16:49 0 [Note] WSREP: wsrep_load(): Galera 4.20(rXXXX) by Codership Oy <info@codership.com> loaded successfully.
Feb 13 23:16:49 DB_1 mysql-start[20324]: 2025-02-13 23:16:49 0 [Note] WSREP: Initializing allowlist service v1
Feb 13 23:16:49 DB_1 mysql-start[20324]: 2025-02-13 23:16:49 0 [Note] WSREP: Initializing event service v1
Feb 13 23:16:49 DB_1 mysql-start[20324]: 2025-02-13 23:16:49 0 [Note] WSREP: Resolved symbol 'wsrep_node_isolation_mode_set_v1'
Feb 13 23:16:49 DB_1 mysql-start[20324]: 2025-02-13 23:16:49 0 [Note] WSREP: Symbol 'wsrep_certify_v1' not found from provider
Feb 13 23:16:49 DB_1 mysql-start[20324]: 2025-02-13 23:16:49 0 [Note] WSREP: CRC-32C: using "slicing-by-8" algorithm.
Feb 13 23:16:49 DB_1 mysql-start[20324]: 2025-02-13 23:16:49 0 [Note] WSREP: Found saved state: ab262b68-e4b4-11ef-b301-2fd85ce810cd:675857, safe_to_bootstrap: 0
Feb 13 23:16:49 DB_1 mysql-start[20324]: 2025-02-13 23:16:49 0 [Note] WSREP: GCache DEBUG: opened preamble:
Feb 13 23:16:49 DB_1 mysql-start[20324]: Version: 2
Feb 13 23:16:49 DB_1 mysql-start[20324]: UUID: ab262b68-e4b4-11ef-b301-2fd85ce810cd
Feb 13 23:16:49 DB_1 mysql-start[20324]: Seqno: 618625 - 675857
Feb 13 23:16:49 DB_1 mysql-start[20324]: Offset: 112350024
Feb 13 23:16:49 DB_1 mysql-start[20324]: Synced: 1
Feb 13 23:16:49 DB_1 mysql-start[20324]: 2025-02-13 23:16:49 0 [Note] WSREP: Recovering GCache ring buffer: version: 2, UUID: ab262b68-e4b4-11ef-b301-2fd85ce810cd, offset: 112350024
Feb 13 23:16:49 DB_1 mysql-start[20324]: 2025-02-13 23:16:49 0 [Note] WSREP: GCache::RingBuffer initial scan... 0.0% (0/134217752 bytes) complete.
Feb 13 23:16:49 DB_1 mysql-start[20324]: 2025-02-13 23:16:49 0 [Note] WSREP: GCache::RingBuffer initial scan... 100.0% (134217752/134217752 bytes) complete.
Feb 13 23:16:49 DB_1 mysql-start[20324]: 2025-02-13 23:16:49 0 [Note] WSREP: Recovering GCache ring buffer: found gapless sequence 618625-675857
Feb 13 23:16:49 DB_1 mysql-start[20324]: 2025-02-13 23:16:49 0 [Note] WSREP: GCache::RingBuffer unused buffers scan... 0.0% (0/134213856 bytes) complete.
Feb 13 23:16:49 DB_1 mysql-start[20324]: 2025-02-13 23:16:49 0 [Note] WSREP: GCache::RingBuffer unused buffers scan... 100.0% (134213856/134213856 bytes) complete.
Feb 13 23:16:49 DB_1 mysql-start[20324]: 2025-02-13 23:16:49 0 [Note] WSREP: Recovering GCache ring buffer: found 11/57244 locked buffers
Feb 13 23:16:49 DB_1 mysql-start[20324]: 2025-02-13 23:16:49 0 [Note] WSREP: Recovering GCache ring buffer: free space: 6400/134217728
Feb 13 23:16:53 DB_1 mysql-start[20324]: 2025-02-13 23:16:53 0 [Note] WSREP: Passing config to GCS: base_dir = /var/lib/mysql/; base_host = 10.10.10.4; base_port = 4567; cert.log_conflicts = no; cert.optimistic_pa = yes; debug = no; evs.auto_evict = 0; evs.delay_margin = PT1S; evs.delayed_keep_period = PT30S; evs.inactive_check_period = PT0.5S; evs.inactive_timeout = PT15S; evs.join_retrans_period = PT1S; evs.max_install_timeouts = 3; evs.send_window = 4; evs.stats_report_period = PT1M; evs.suspect_timeout = PT5S; evs.user_send_window = 2; evs.view_forget_timeout = PT24H; gcache.dir = /var/lib/mysql/; gcache.keep_pages_size = 0; gcache.mem_size = 0; gcache.name = galera.cache; gcache.page_size = 128M; gcache.recover = yes; gcache.size = 128M; gcomm.thread_prio = ; gcs.fc_debug = 0; gcs.fc_factor = 1.0; gcs.fc_limit = 16; gcs.fc_master_slave = no; gcs.fc_single_primary = no; gcs.max_packet_size = 64500; gcs.max_throttle = 0.25; gcs.recv_q_hard_limit = 9223372036854775807; gcs.recv_q_soft_limit = 0.25; gcs.sync_donor = no; gmcast.segment = 0; gmcast.version = 0; pc.announce_ti
Feb 13 23:16:53 DB_1 mysql-start[20324]: 2025-02-13 23:16:53 0 [Note] WSREP: Service thread queue flushed.
Feb 13 23:16:53 DB_1 mysql-start[20324]: 2025-02-13 23:16:53 0 [Note] WSREP: ####### Assign initial position for certification: ab262b68-e4b4-11ef-b301-2fd85ce810cd:675857, protocol version: -1
Feb 13 23:16:53 DB_1 mysql-start[20324]: 2025-02-13 23:16:53 0 [Note] WSREP: Start replication
Feb 13 23:16:53 DB_1 mysql-start[20324]: 2025-02-13 23:16:53 0 [Note] WSREP: Connecting with bootstrap option: 0
Feb 13 23:16:53 DB_1 mysql-start[20324]: 2025-02-13 23:16:53 0 [Note] WSREP: Setting GCS initial position to ab262b68-e4b4-11ef-b301-2fd85ce810cd:675857
Feb 13 23:16:53 DB_1 mysql-start[20324]: 2025-02-13 23:16:53 0 [Note] WSREP: protonet asio version 0
Feb 13 23:16:53 DB_1 mysql-start[20324]: 2025-02-13 23:16:53 0 [Note] WSREP: Using CRC-32C for message checksums.
Feb 13 23:16:53 DB_1 mysql-start[20324]: 2025-02-13 23:16:53 0 [Note] WSREP: backend: asio
Feb 13 23:16:53 DB_1 mysql-start[20324]: 2025-02-13 23:16:53 0 [Note] WSREP: gcomm thread scheduling priority set to other:0
Feb 13 23:16:53 DB_1 mysql-start[20324]: 2025-02-13 23:16:53 0 [Note] WSREP: access file(/var/lib/mysql//gvwstate.dat) failed(No such file or directory)
Feb 13 23:16:53 DB_1 mysql-start[20324]: 2025-02-13 23:16:53 0 [Note] WSREP: restore pc from disk failed
Feb 13 23:16:53 DB_1 mysql-start[20324]: 2025-02-13 23:16:53 0 [Note] WSREP: GMCast version 0
Feb 13 23:16:53 DB_1 mysql-start[20324]: 2025-02-13 23:16:53 0 [Note] WSREP: (3af59762-ae09, 'tcp://0.0.0.0:4567') listening at tcp://0.0.0.0:4567
Feb 13 23:16:53 DB_1 mysql-start[20324]: 2025-02-13 23:16:53 0 [Note] WSREP: (3af59762-ae09, 'tcp://0.0.0.0:4567') multicast: , ttl: 1
Feb 13 23:16:53 DB_1 mysql-start[20324]: 2025-02-13 23:16:53 0 [Note] WSREP: EVS version 1
Feb 13 23:16:53 DB_1 mysql-start[20324]: 2025-02-13 23:16:53 0 [Note] WSREP: gcomm: connecting to group 'galera_cluster', peer '10.10.10.4:,10.10.10.5:,10.10.10.6:'
Feb 13 23:16:53 DB_1 mysql-start[20324]: 2025-02-13 23:16:53 0 [Note] WSREP: (3af59762-ae09, 'tcp://0.0.0.0:4567') Found matching local endpoint for a connection, blacklisting address tcp://10.10.10.4:4567
Feb 13 23:16:53 DB_1 mysql-start[20324]: 2025-02-13 23:16:53 0 [Note] WSREP: (3af59762-ae09, 'tcp://0.0.0.0:4567') connection established to ee2b4268-a96d tcp://10.10.10.6:4567
Feb 13 23:16:54 DB_1 mysql-start[20324]: 2025-02-13 23:16:54 0 [Note] WSREP: (3af59762-ae09, 'tcp://0.0.0.0:4567') connection established to 172524d0-ba72 tcp://10.10.10.5:4567
Feb 13 23:16:54 DB_1 mysql-start[20324]: 2025-02-13 23:16:54 0 [Note] WSREP: EVS version upgrade 0 -> 1
Feb 13 23:16:54 DB_1 mysql-start[20324]: 2025-02-13 23:16:54 0 [Note] WSREP: declaring 172524d0-ba72 at tcp://10.10.10.5:4567 stable
Feb 13 23:16:54 DB_1 mysql-start[20324]: 2025-02-13 23:16:54 0 [Note] WSREP: declaring ee2b4268-a96d at tcp://10.10.10.6:4567 stable
Feb 13 23:16:54 DB_1 mysql-start[20324]: 2025-02-13 23:16:54 0 [Note] WSREP: PC protocol upgrade 0 -> 1
Feb 13 23:16:55 DB_1 mysql-start[20324]: 2025-02-13 23:16:55 0 [Note] WSREP: Node 172524d0-ba72 state prim
Feb 13 23:16:55 DB_1 mysql-start[20324]: 2025-02-13 23:16:55 0 [Note] WSREP: view(view_id(PRIM,172524d0-ba72,80) memb {
Feb 13 23:16:55 DB_1 mysql-start[20324]:         172524d0-ba72,0
Feb 13 23:16:55 DB_1 mysql-start[20324]:         3af59762-ae09,0
Feb 13 23:16:55 DB_1 mysql-start[20324]:         ee2b4268-a96d,0
Feb 13 23:16:55 DB_1 mysql-start[20324]: } joined {
Feb 13 23:16:55 DB_1 mysql-start[20324]: } left {
Feb 13 23:16:55 DB_1 mysql-start[20324]: } partitioned {
Feb 13 23:16:55 DB_1 mysql-start[20324]: })
Feb 13 23:16:55 DB_1 mysql-start[20324]: 2025-02-13 23:16:55 0 [Note] WSREP: save pc into disk
Feb 13 23:16:55 DB_1 mysql-start[20324]: 2025-02-13 23:16:55 0 [Note] WSREP: gcomm: connected
Feb 13 23:16:55 DB_1 mysql-start[20324]: 2025-02-13 23:16:55 0 [Note] WSREP: Changing maximum packet size to 64500, resulting msg size: 32636
Feb 13 23:16:55 DB_1 mysql-start[20324]: 2025-02-13 23:16:55 0 [Note] WSREP: Shifting CLOSED -> OPEN (TO: 0)
Feb 13 23:16:55 DB_1 mysql-start[20324]: 2025-02-13 23:16:55 0 [Note] WSREP: Opened channel 'galera_cluster'
Feb 13 23:16:55 DB_1 mysql-start[20324]: 2025-02-13 23:16:55 0 [Note] WSREP: New COMPONENT: primary = yes, bootstrap = no, my_idx = 1, memb_num = 3
Feb 13 23:16:55 DB_1 mysql-start[20324]: 2025-02-13 23:16:55 0 [Note] WSREP: STATE EXCHANGE: Waiting for state UUID.
Feb 13 23:16:55 DB_1 mysql-start[20324]: 2025-02-13 23:16:55 0 [Note] WSREP: STATE EXCHANGE: sent state msg: 3beb7c39-ea58-11ef-942d-52f0776b3b2f
Feb 13 23:16:55 DB_1 mysql-start[20324]: 2025-02-13 23:16:55 0 [Note] WSREP: STATE EXCHANGE: got state msg: 3beb7c39-ea58-11ef-942d-52f0776b3b2f from 0 (DB_2)
Feb 13 23:16:55 DB_1 mysql-start[20324]: 2025-02-13 23:16:55 0 [Note] WSREP: Initializing config service v1
Feb 13 23:16:55 DB_1 mysql-start[20324]: 2025-02-13 23:16:55 0 [Note] WSREP: STATE EXCHANGE: got state msg: 3beb7c39-ea58-11ef-942d-52f0776b3b2f from 2 (DB_3)
Feb 13 23:16:55 DB_1 mysql-start[20324]: 2025-02-13 23:16:55 1 [Note] WSREP: Starting rollbacker thread 1
Feb 13 23:16:55 DB_1 mysql-start[20324]: 2025-02-13 23:16:55 2 [Note] WSREP: Starting applier thread 2
Feb 13 23:16:55 DB_1 mysql-start[20324]: 2025-02-13 23:16:55 0 [Note] WSREP: Deinitializing config service v1
Feb 13 23:16:55 DB_1 mysql-start[20324]: 2025-02-13 23:16:55 0 [Note] WSREP: STATE EXCHANGE: got state msg: 3beb7c39-ea58-11ef-942d-52f0776b3b2f from 1 (DB_1)
Feb 13 23:16:55 DB_1 mysql-start[20324]: 2025-02-13 23:16:55 0 [Note] WSREP: Quorum results:
Feb 13 23:16:55 DB_1 mysql-start[20324]:         version    = 6,
Feb 13 23:16:55 DB_1 mysql-start[20324]:         component  = PRIMARY,
Feb 13 23:16:55 DB_1 mysql-start[20324]:         conf_id    = 70,
Feb 13 23:16:55 DB_1 mysql-start[20324]:         members    = 2/3 (joined/total),
Feb 13 23:16:55 DB_1 mysql-start[20324]:         act_id     = 679274,
Feb 13 23:16:55 DB_1 mysql-start[20324]:         last_appl. = 679175,
Feb 13 23:16:55 DB_1 mysql-start[20324]:         protocols  = 4/11/4 (gcs/repl/appl),
Feb 13 23:16:55 DB_1 mysql-start[20324]:         vote policy= 0,
Feb 13 23:16:55 DB_1 mysql-start[20324]:         group UUID = ab262b68-e4b4-11ef-b301-2fd85ce810cd
Feb 13 23:16:55 DB_1 mysql-start[20324]: 2025-02-13 23:16:55 0 [Note] WSREP: Flow-control interval: [28, 28]
Feb 13 23:16:55 DB_1 mysql-start[20324]: 2025-02-13 23:16:55 0 [Note] WSREP: Shifting OPEN -> PRIMARY (TO: 679275)
Feb 13 23:16:55 DB_1 mysql-start[20324]: 2025-02-13 23:16:55 2 [Note] WSREP: ####### processing CC 679275, local, ordered
Feb 13 23:16:55 DB_1 mysql-start[20324]: 2025-02-13 23:16:55 2 [Note] WSREP: Process first view: ab262b68-e4b4-11ef-b301-2fd85ce810cd my uuid: 3af59762-ea58-11ef-ae09-ba0c3aa18b63
Feb 13 23:16:55 DB_1 mysql-start[20324]: 2025-02-13 23:16:55 2 [Note] WSREP: Server DB_1 connected to cluster at position ab262b68-e4b4-11ef-b301-2fd85ce810cd:679275 with ID 3af59762-ea58-11ef-ae09-ba0c3aa18b63
Feb 13 23:16:55 DB_1 mysql-start[20324]: 2025-02-13 23:16:55 2 [Note] WSREP: Server status change disconnected -> connected
Feb 13 23:16:55 DB_1 mysql-start[20324]: 2025-02-13 23:16:55 2 [Note] WSREP: ####### My UUID: 3af59762-ea58-11ef-ae09-ba0c3aa18b63
Feb 13 23:16:55 DB_1 mysql-start[20324]: 2025-02-13 23:16:55 2 [Note] WSREP: Cert index reset to 00000000-0000-0000-0000-000000000000:-1 (proto: 11), state transfer needed: yes
Feb 13 23:16:55 DB_1 mysql-start[20324]: 2025-02-13 23:16:55 0 [Note] WSREP: Service thread queue flushed.
Feb 13 23:16:55 DB_1 mysql-start[20324]: 2025-02-13 23:16:55 2 [Note] WSREP: ####### Assign initial position for certification: 00000000-0000-0000-0000-000000000000:-1, protocol version: -1
Feb 13 23:16:55 DB_1 mysql-start[20324]: 2025-02-13 23:16:55 2 [Note] WSREP: State transfer required:
Feb 13 23:16:55 DB_1 mysql-start[20324]:         Group state: ab262b68-e4b4-11ef-b301-2fd85ce810cd:679275
Feb 13 23:16:55 DB_1 mysql-start[20324]:         Local state: ab262b68-e4b4-11ef-b301-2fd85ce810cd:675857
Feb 13 23:16:55 DB_1 mysql-start[20324]: 2025-02-13 23:16:55 2 [Note] WSREP: Server status change connected -> joiner
Feb 13 23:16:55 DB_1 mysql-start[20324]: 2025-02-13 23:16:55 0 [Note] WSREP: Joiner monitor thread started to monitor
Feb 13 23:16:55 DB_1 mysql-start[20324]: 2025-02-13 23:16:55 0 [Note] WSREP: Running: 'wsrep_sst_rsync --role 'joiner' --address '10.10.10.4' --datadir '/var/lib/mysql/' --defaults-file '/nix/store/jyh9f83b0zkirx7gqk07jbrp1cqzl1pr-my.cnf' --parent 20324 --progress 0 --mysqld-args --defaults-file=/etc/my.cnf --user=mysql --datadir=/var/lib/mysql --basedir=/nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5'
Feb 13 23:16:55 DB_1 mysql-start[20379]: WSREP_SST: [INFO] rsync SST started on joiner (20250213 23:16:55.931)
Feb 13 23:16:56 DB_1 mysql-start[20379]: WSREP_SST: [INFO] 'ss' is selected as a socket information utility. (20250213 23:16:56.041)
Feb 13 23:16:56 DB_1 mysql-start[20500]: Cannot open netlink socket: Address family not supported by protocol
Feb 13 23:16:56 DB_1 rsyncd[20503]: rsyncd version 3.4.1 starting, listening on port 4444
Feb 13 23:16:56 DB_1 mysql-start[20324]: 2025-02-13 23:16:56 2 [Note] WSREP: ####### IST uuid:ab262b68-e4b4-11ef-b301-2fd85ce810cd f: 675858, l: 679275, STRv: 3
Feb 13 23:16:56 DB_1 mysql-start[20324]: 2025-02-13 23:16:56 2 [Note] WSREP: IST receiver addr using tcp://10.10.10.4:4568
Feb 13 23:16:56 DB_1 mysql-start[20324]: 2025-02-13 23:16:56 2 [Note] WSREP: Prepared IST receiver for 675858-679275, listening at: tcp://10.10.10.4:4568
Feb 13 23:16:56 DB_1 mysql-start[20324]: 2025-02-13 23:16:56 0 [Note] WSREP: Member 1.0 (DB_1) requested state transfer from '*any*'. Selected 0.0 (DB_2)(SYNCED) as donor.
Feb 13 23:16:56 DB_1 mysql-start[20324]: 2025-02-13 23:16:56 0 [Note] WSREP: Shifting PRIMARY -> JOINER (TO: 679279)
Feb 13 23:16:56 DB_1 mysql-start[20324]: 2025-02-13 23:16:56 2 [Note] WSREP: Requesting state transfer: success, donor: 0
Feb 13 23:16:56 DB_1 rsyncd[20515]: name lookup failed for 10.10.10.5: Name or service not known
Feb 13 23:16:56 DB_1 rsyncd[20515]: connect from UNKNOWN (10.10.10.5)
Feb 13 23:16:56 DB_1 rsyncd[20515]: rsync allowed access on module rsync_sst from UNKNOWN (10.10.10.5)
Feb 13 23:16:56 DB_1 rsyncd[20515]: rsync to rsync_sst/ from UNKNOWN (10.10.10.5)
Feb 13 23:16:56 DB_1 rsyncd[20515]: receiving file list
Feb 13 23:16:57 DB_1 mysql-start[20324]: 2025-02-13 23:16:57 0 [Note] WSREP: 0.0 (DB_2): State transfer to 1.0 (DB_1) complete.
Feb 13 23:16:57 DB_1 mysql-start[20324]: 2025-02-13 23:16:57 0 [Note] WSREP: Member 0.0 (DB_2) synced with group.
Feb 13 23:16:57 DB_1 rsyncd[20515]: sent 48 bytes  received 198 bytes  total size 53
Feb 13 23:16:57 DB_1 mysql-start[20379]: WSREP_SST: [INFO] Galera co-ords from recovery: ab262b68-e4b4-11ef-b301-2fd85ce810cd:675857 0 (20250213 23:16:57.234)
Feb 13 23:16:57 DB_1 mysql-start[20379]: WSREP_SST: [INFO] rsync IST completed on joiner (20250213 23:16:57.236)
Feb 13 23:16:57 DB_1 mysql-start[20379]: WSREP_SST: [INFO] Joiner cleanup: rsync PID=20503, stunnel PID=0 (20250213 23:16:57.239)
Feb 13 23:16:57 DB_1 mysql-start[20324]: 2025-02-13 23:16:57 0 [Note] WSREP: (3af59762-ae09, 'tcp://0.0.0.0:4567') turning message relay requesting off
Feb 13 23:16:57 DB_1 rsyncd[20503]: sent 0 bytes  received 0 bytes  total size 0
Feb 13 23:16:57 DB_1 mysql-start[20379]: WSREP_SST: [INFO] Joiner cleanup done. (20250213 23:16:57.810)
Feb 13 23:16:57 DB_1 mysql-start[20324]: 2025-02-13 23:16:57 3 [Note] WSREP: SST received
Feb 13 23:16:57 DB_1 mysql-start[20324]: 2025-02-13 23:16:57 3 [Note] WSREP: Server status change joiner -> initializing
Feb 13 23:16:57 DB_1 mysql-start[20324]: 2025-02-13 23:16:57 0 [Note] InnoDB: Compressed tables use zlib 1.3.1
Feb 13 23:16:57 DB_1 mysql-start[20324]: 2025-02-13 23:16:57 0 [Note] InnoDB: Number of transaction pools: 1
Feb 13 23:16:57 DB_1 mysql-start[20324]: 2025-02-13 23:16:57 0 [Note] InnoDB: Using generic crc32 instructions
Feb 13 23:16:57 DB_1 mysql-start[20324]: 2025-02-13 23:16:57 0 [Note] InnoDB: Using liburing
Feb 13 23:16:57 DB_1 mysql-start[20324]: 2025-02-13 23:16:57 0 [Note] InnoDB: Initializing buffer pool, total size = 0.750GiB, chunk size = 12.000MiB
Feb 13 23:16:57 DB_1 mysql-start[20324]: 2025-02-13 23:16:57 0 [Note] InnoDB: Initialized memory pressure event listener
Feb 13 23:16:57 DB_1 mysql-start[20324]: 2025-02-13 23:16:57 0 [Note] InnoDB: Completed initialization of buffer pool
Feb 13 23:16:57 DB_1 mysql-start[20324]: 2025-02-13 23:16:57 0 [Note] InnoDB: Buffered log writes (block size=512 bytes)
Feb 13 23:16:57 DB_1 mysql-start[20324]: 2025-02-13 23:16:57 0 [Note] InnoDB: End of log at LSN=53506205500
Feb 13 23:16:58 DB_1 mysql-start[20324]: 2025-02-13 23:16:58 0 [Note] InnoDB: Opened 3 undo tablespaces
Feb 13 23:16:58 DB_1 mysql-start[20324]: 2025-02-13 23:16:58 0 [Note] InnoDB: 128 rollback segments in 3 undo tablespaces are active.
Feb 13 23:16:58 DB_1 mysql-start[20324]: 2025-02-13 23:16:58 0 [Note] InnoDB: Setting file './ibtmp1' size to 12.000MiB. Physically writing the file full; Please wait ...
Feb 13 23:16:58 DB_1 mysql-start[20324]: 2025-02-13 23:16:58 0 [Note] InnoDB: File './ibtmp1' size is now 12.000MiB.
Feb 13 23:16:58 DB_1 mysql-start[20324]: 2025-02-13 23:16:58 0 [Note] InnoDB: log sequence number 53506205500; transaction id 15552843
Feb 13 23:16:58 DB_1 mysql-start[20324]: 2025-02-13 23:16:58 0 [Note] Plugin 'FEEDBACK' is disabled.
Feb 13 23:16:58 DB_1 mysql-start[20324]: 2025-02-13 23:16:58 0 [Note] InnoDB: Loading buffer pool(s) from /var/lib/mysql/ib_buffer_pool
Feb 13 23:16:58 DB_1 mysql-start[20324]: 2025-02-13 23:16:58 0 [Warning] 'innodb-buffer-pool-instances' was removed. It does nothing now and exists only for compatibility with old my.cnf files.
Feb 13 23:16:58 DB_1 mysql-start[20324]: 2025-02-13 23:16:58 0 [Note] Server socket created on IP: '0.0.0.0'.
Feb 13 23:17:00 DB_1 mysql-start[20324]: 2025-02-13 23:17:00 0 [Note] InnoDB: Checksum mismatch in datafile: ./mysql/time_zone_transition.ibd, Space ID: 339, Flags: 21
Feb 13 23:17:00 DB_1 mysql-start[20324]: 2025-02-13 23:17:00 0 [ERROR] InnoDB: Could not find a valid tablespace file for mysql/time_zone_transition. Please refer to https://mariadb.com/kb/en/innodb-data-dictionary-troubleshooting/ for how to resolve the issue.
Feb 13 23:17:00 DB_1 mysql-start[20324]: 2025-02-13 23:17:00 0 [Warning] Can't open and lock time zone table: Got error 194 "Tablespace is missing for a table" from storage engine InnoDB trying to live without them
Feb 13 23:17:00 DB_1 mysql-start[20324]: 2025-02-13 23:17:00 0 [Note] mysqld: Event Scheduler: Loaded 0 events
Feb 13 23:17:00 DB_1 mysql-start[20324]: 2025-02-13 23:17:00 0 [Note] WSREP: wsrep_init_schema_and_SR (nil)
Feb 13 23:17:02 DB_1 mysql-start[20324]: 2025-02-13 23:17:02 0 [Note] InnoDB: Buffer pool(s) load completed at 250213 23:17:02
Feb 13 23:17:02 DB_1 mysql-start[20324]: 2025-02-13 23:17:02 0 [Note] WSREP: Server initialized
Feb 13 23:17:02 DB_1 mysql-start[20324]: 2025-02-13 23:17:02 0 [Note] WSREP: Server status change initializing -> initialized
Feb 13 23:17:02 DB_1 mysql-start[20324]: 2025-02-13 23:17:02 3 [Note] WSREP: Recovered position from storage: ab262b68-e4b4-11ef-b301-2fd85ce810cd:675857
Feb 13 23:17:02 DB_1 mysql-start[20324]: 2025-02-13 23:17:02 3 [Note] WSREP: Recovered view from SST:
Feb 13 23:17:02 DB_1 mysql-start[20324]:   id: ab262b68-e4b4-11ef-b301-2fd85ce810cd:675848
Feb 13 23:17:02 DB_1 mysql-start[20324]:   status: primary
Feb 13 23:17:02 DB_1 mysql-start[20324]:   protocol_version: 4
Feb 13 23:17:02 DB_1 mysql-start[20324]:   capabilities: MULTI-MASTER, CERTIFICATION, PARALLEL_APPLYING, REPLAY, ISOLATION, PAUSE, CAUSAL_READ, INCREMENTAL_WS, UNORDERED, PREORDERED, STREAMING, NBO
Feb 13 23:17:02 DB_1 mysql-start[20324]:   final: no
Feb 13 23:17:02 DB_1 mysql-start[20324]:   own_index: -1
Feb 13 23:17:02 DB_1 mysql-start[20324]:   members(3):
Feb 13 23:17:02 DB_1 mysql-start[20324]:         0: 172524d0-ea51-11ef-ba72-37687959ae8f, DB_2
Feb 13 23:17:02 DB_1 mysql-start[20324]:         1: 4654ed82-ea53-11ef-a265-f26b1d6f0e04, DB_1
Feb 13 23:17:02 DB_1 mysql-start[20324]:         2: ee2b4268-e8d2-11ef-a96d-fb7373fb82b6, DB_3
Feb 13 23:17:02 DB_1 mysql-start[20324]: 2025-02-13 23:17:02 3 [Note] WSREP: wsrep_notify_cmd is not defined, skipping notification.
Feb 13 23:17:02 DB_1 mysql-start[20324]: 2025-02-13 23:17:02 6 [Note] WSREP: Recovered cluster id ab262b68-e4b4-11ef-b301-2fd85ce810cd
Feb 13 23:17:02 DB_1 mysql-start[20324]: 2025-02-13 23:17:02 3 [Note] WSREP: SST received: ab262b68-e4b4-11ef-b301-2fd85ce810cd:675857
Feb 13 23:17:02 DB_1 mysql-start[20324]: 2025-02-13 23:17:02 3 [Note] WSREP: SST succeeded for position ab262b68-e4b4-11ef-b301-2fd85ce810cd:675857
Feb 13 23:17:02 DB_1 mysql-start[20324]: 2025-02-13 23:17:02 0 [Note] WSREP: Joiner monitor thread ended with total time 7 sec
Feb 13 23:17:02 DB_1 mysql-start[20324]: 2025-02-13 23:17:02 2 [Note] WSREP: Installed new state from SST: ab262b68-e4b4-11ef-b301-2fd85ce810cd:675857
Feb 13 23:17:02 DB_1 mysql-start[20324]: 2025-02-13 23:17:02 0 [Note] /nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mysqld: ready for connections.
Feb 13 23:17:02 DB_1 mysql-start[20324]: Version: '11.4.5-MariaDB'  socket: '/run/mysqld/mysqld.sock'  port: 3306  MariaDB Server
Feb 13 23:17:02 DB_1 mysql-start[20324]: 2025-02-13 23:17:02 2 [Note] WSREP: Receiving IST: 3418 writesets, seqnos 675858-679275
Feb 13 23:17:02 DB_1 mysql-start[20324]: 2025-02-13 23:17:02 0 [Note] WSREP: ####### IST applying starts with 675858
Feb 13 23:17:02 DB_1 mysql-start[20324]: 2025-02-13 23:17:02 0 [Note] WSREP: ####### IST current seqno initialized to 675858
Feb 13 23:17:02 DB_1 mysql-start[20324]: 2025-02-13 23:17:02 0 [Note] WSREP: Receiving IST... 0.0% (0/3418 events) complete.
Feb 13 23:17:02 DB_1 mysql-start[20324]: 2025-02-13 23:17:02 0 [Note] WSREP: REPL Protocols: 11 (6)
Feb 13 23:17:02 DB_1 mysql-start[20324]: 2025-02-13 23:17:02 0 [Note] WSREP: Service thread queue flushed.
Feb 13 23:17:02 DB_1 mysql-start[20324]: 2025-02-13 23:17:02 0 [Note] WSREP: ####### Assign initial position for certification: ab262b68-e4b4-11ef-b301-2fd85ce810cd:675857, protocol version: 6
Feb 13 23:17:02 DB_1 mysql-start[20324]: 2025-02-13 23:17:02 0 [Note] WSREP: REPL Protocols: 11 (6)
Feb 13 23:17:02 DB_1 mysql-start[20324]: 2025-02-13 23:17:02 0 [Note] WSREP: ####### Adjusting cert position: 675857 -> 675858
Feb 13 23:17:02 DB_1 mysql-start[20324]: 2025-02-13 23:17:02 0 [Note] WSREP: Service thread queue flushed.
Feb 13 23:17:02 DB_1 mysql-start[20324]: 2025-02-13 23:17:02 0 [Note] WSREP: Lowest cert index boundary for CC from ist: 675858
Feb 13 23:17:02 DB_1 mysql-start[20324]: 2025-02-13 23:17:02 0 [Note] WSREP: Min available from gcache for CC from ist: 618630
Feb 13 23:17:02 DB_1 mysql-start[20324]: 2025-02-13 23:17:02 2 [Note] WSREP: ================================================
Feb 13 23:17:02 DB_1 mysql-start[20324]: View:
Feb 13 23:17:02 DB_1 mysql-start[20324]:   id: ab262b68-e4b4-11ef-b301-2fd85ce810cd:675858
Feb 13 23:17:02 DB_1 mysql-start[20324]:   status: primary
Feb 13 23:17:02 DB_1 mysql-start[20324]:   protocol_version: 4
Feb 13 23:17:02 DB_1 mysql-start[20324]:   capabilities: MULTI-MASTER, CERTIFICATION, PARALLEL_APPLYING, REPLAY, ISOLATION, PAUSE, CAUSAL_READ, INCREMENTAL_WS, UNORDERED, PREORDERED, STREAMING, NBO
Feb 13 23:17:02 DB_1 mysql-start[20324]:   final: no
Feb 13 23:17:02 DB_1 mysql-start[20324]:   own_index: -1
Feb 13 23:17:02 DB_1 mysql-start[20324]:   members(2):
Feb 13 23:17:02 DB_1 mysql-start[20324]:         0: 172524d0-ea51-11ef-ba72-37687959ae8f, DB_2
Feb 13 23:17:02 DB_1 mysql-start[20324]:         1: ee2b4268-e8d2-11ef-a96d-fb7373fb82b6, DB_3
Feb 13 23:17:02 DB_1 mysql-start[20324]: =================================================
Feb 13 23:17:02 DB_1 mysql-start[20324]: 2025-02-13 23:17:02 2 [Note] WSREP: wsrep_notify_cmd is not defined, skipping notification.
Feb 13 23:17:02 DB_1 mysql-start[20324]: 2025-02-13 23:17:02 0 [Note] WSREP: IST preload starting at 679176
Feb 13 23:17:02 DB_1 mysql-post-start[20580]: Galera cluster detected, waiting for node to be synced...
Feb 13 23:17:02 DB_1 mysql-post-start[20585]: /nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mysql: Deprecated program name. It will be removed in a future release, use '/nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mariadb' instead
Feb 13 23:17:03 DB_1 mysql-post-start[20580]: Current state: Joining: - Waiting for 1 second...
Feb 13 23:17:04 DB_1 mysql-post-start[20591]: /nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mysql: Deprecated program name. It will be removed in a future release, use '/nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mariadb' instead
Feb 13 23:17:04 DB_1 mysql-post-start[20580]: Current state: Joining: - Waiting for 1 second...
Feb 13 23:17:05 DB_1 mysql-post-start[20595]: /nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mysql: Deprecated program name. It will be removed in a future release, use '/nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mariadb' instead
Feb 13 23:17:05 DB_1 mysql-post-start[20580]: Current state: Joining: - Waiting for 1 second...
Feb 13 23:17:06 DB_1 mysql-post-start[20599]: /nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mysql: Deprecated program name. It will be removed in a future release, use '/nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mariadb' instead
Feb 13 23:17:06 DB_1 mysql-post-start[20580]: Current state: Joining: - Waiting for 1 second...
Feb 13 23:17:07 DB_1 mysql-start[20324]: 2025-02-13 23:17:07 15 [Warning] IP address '10.10.10.30' could not be resolved: Name or service not known
Feb 13 23:17:07 DB_1 mysql-start[20324]: 2025-02-13 23:17:07 14 [Warning] IP address '10.10.10.30' could not be resolved: Name or service not known
Feb 13 23:17:07 DB_1 mysql-start[20324]: 2025-02-13 23:17:07 13 [Warning] IP address '10.10.10.30' could not be resolved: Name or service not known
Feb 13 23:17:07 DB_1 mysql-post-start[20612]: /nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mysql: Deprecated program name. It will be removed in a future release, use '/nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mariadb' instead
Feb 13 23:17:07 DB_1 mysql-post-start[20580]: Current state: Joining: - Waiting for 1 second...
Feb 13 23:17:08 DB_1 mysql-post-start[20617]: /nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mysql: Deprecated program name. It will be removed in a future release, use '/nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mariadb' instead
Feb 13 23:17:08 DB_1 mysql-post-start[20580]: Current state: Joining: - Waiting for 1 second...
Feb 13 23:17:09 DB_1 mysql-post-start[20626]: /nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mysql: Deprecated program name. It will be removed in a future release, use '/nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mariadb' instead
Feb 13 23:17:09 DB_1 mysql-post-start[20580]: Current state: Joining: - Waiting for 1 second...
Feb 13 23:17:10 DB_1 mysql-post-start[20630]: /nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mysql: Deprecated program name. It will be removed in a future release, use '/nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mariadb' instead
Feb 13 23:17:11 DB_1 mysql-post-start[20580]: Current state: Joining: - Waiting for 1 second...
Feb 13 23:17:12 DB_1 mysql-post-start[20634]: /nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mysql: Deprecated program name. It will be removed in a future release, use '/nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mariadb' instead
Feb 13 23:17:12 DB_1 mysql-post-start[20580]: Current state: Joining: - Waiting for 1 second...
Feb 13 23:17:13 DB_1 mysql-post-start[20638]: /nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mysql: Deprecated program name. It will be removed in a future release, use '/nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mariadb' instead
Feb 13 23:17:13 DB_1 mysql-post-start[20580]: Current state: Joining: - Waiting for 1 second...
Feb 13 23:17:14 DB_1 mysql-post-start[20642]: /nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mysql: Deprecated program name. It will be removed in a future release, use '/nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mariadb' instead
Feb 13 23:17:14 DB_1 mysql-post-start[20580]: Current state: Joining: - Waiting for 1 second...
Feb 13 23:17:15 DB_1 mysql-post-start[20646]: /nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mysql: Deprecated program name. It will be removed in a future release, use '/nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mariadb' instead
Feb 13 23:17:15 DB_1 mysql-post-start[20580]: Current state: Joining: - Waiting for 1 second...
Feb 13 23:17:16 DB_1 mysql-post-start[20650]: /nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mysql: Deprecated program name. It will be removed in a future release, use '/nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mariadb' instead
Feb 13 23:17:16 DB_1 mysql-post-start[20580]: Current state: Joining: - Waiting for 1 second...
Feb 13 23:17:17 DB_1 mysql-post-start[20654]: /nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mysql: Deprecated program name. It will be removed in a future release, use '/nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mariadb' instead
Feb 13 23:17:18 DB_1 mysql-post-start[20580]: Current state: Joining: - Waiting for 1 second...
Feb 13 23:17:19 DB_1 mysql-post-start[20658]: /nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mysql: Deprecated program name. It will be removed in a future release, use '/nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mariadb' instead
Feb 13 23:17:19 DB_1 mysql-post-start[20580]: Current state: Joining: - Waiting for 1 second...
Feb 13 23:17:20 DB_1 mysql-post-start[20662]: /nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mysql: Deprecated program name. It will be removed in a future release, use '/nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mariadb' instead
Feb 13 23:17:20 DB_1 mysql-post-start[20580]: Current state: Joining: - Waiting for 1 second...
Feb 13 23:17:21 DB_1 mysql-post-start[20666]: /nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mysql: Deprecated program name. It will be removed in a future release, use '/nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mariadb' instead
Feb 13 23:17:21 DB_1 mysql-post-start[20580]: Current state: Joining: - Waiting for 1 second...
Feb 13 23:17:22 DB_1 mysql-start[20324]: 2025-02-13 23:17:22 0 [Note] WSREP: REPL Protocols: 11 (6)
Feb 13 23:17:22 DB_1 mysql-start[20324]: 2025-02-13 23:17:22 0 [Note] WSREP: ####### Adjusting cert position: 679274 -> 679275
Feb 13 23:17:22 DB_1 mysql-start[20324]: 2025-02-13 23:17:22 0 [Note] WSREP: Service thread queue flushed.
Feb 13 23:17:22 DB_1 mysql-start[20324]: 2025-02-13 23:17:22 0 [Note] WSREP: Lowest cert index boundary for CC from ist: 679176
Feb 13 23:17:22 DB_1 mysql-start[20324]: 2025-02-13 23:17:22 0 [Note] WSREP: Min available from gcache for CC from ist: 621214
Feb 13 23:17:22 DB_1 mysql-start[20324]: 2025-02-13 23:17:22 0 [Note] WSREP: Receiving IST... 100.0% (3418/3418 events) complete.
Feb 13 23:17:22 DB_1 mysql-start[20324]: 2025-02-13 23:17:22 2 [Note] WSREP: ================================================
Feb 13 23:17:22 DB_1 mysql-start[20324]: View:
Feb 13 23:17:22 DB_1 mysql-start[20324]:   id: ab262b68-e4b4-11ef-b301-2fd85ce810cd:679275
Feb 13 23:17:22 DB_1 mysql-start[20324]:   status: primary
Feb 13 23:17:22 DB_1 mysql-start[20324]:   protocol_version: 4
Feb 13 23:17:22 DB_1 mysql-start[20324]:   capabilities: MULTI-MASTER, CERTIFICATION, PARALLEL_APPLYING, REPLAY, ISOLATION, PAUSE, CAUSAL_READ, INCREMENTAL_WS, UNORDERED, PREORDERED, STREAMING, NBO
Feb 13 23:17:22 DB_1 mysql-start[20324]:   final: no
Feb 13 23:17:22 DB_1 mysql-start[20324]:   own_index: 1
Feb 13 23:17:22 DB_1 mysql-start[20324]:   members(3):
Feb 13 23:17:22 DB_1 mysql-start[20324]:         0: 172524d0-ea51-11ef-ba72-37687959ae8f, DB_2
Feb 13 23:17:22 DB_1 mysql-start[20324]:         1: 3af59762-ea58-11ef-ae09-ba0c3aa18b63, DB_1
Feb 13 23:17:22 DB_1 mysql-start[20324]:         2: ee2b4268-e8d2-11ef-a96d-fb7373fb82b6, DB_3
Feb 13 23:17:22 DB_1 mysql-start[20324]: =================================================
Feb 13 23:17:22 DB_1 mysql-start[20324]: 2025-02-13 23:17:22 2 [Note] WSREP: Server status change initialized -> joined
Feb 13 23:17:22 DB_1 mysql-start[20324]: 2025-02-13 23:17:22 2 [Note] WSREP: wsrep_notify_cmd is not defined, skipping notification.
Feb 13 23:17:22 DB_1 mysql-post-start[20685]: /nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mysql: Deprecated program name. It will be removed in a future release, use '/nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mariadb' instead
Feb 13 23:17:22 DB_1 mysql-start[20324]: 2025-02-13 23:17:22 2 [Note] WSREP: Draining apply monitors after IST up to 679275
Feb 13 23:17:22 DB_1 mysql-start[20324]: 2025-02-13 23:17:22 2 [Note] WSREP: IST received: ab262b68-e4b4-11ef-b301-2fd85ce810cd:679275
Feb 13 23:17:22 DB_1 mysql-start[20324]: 2025-02-13 23:17:22 2 [Note] WSREP: Lowest cert index boundary for CC from sst: 679176
Feb 13 23:17:22 DB_1 mysql-start[20324]: 2025-02-13 23:17:22 2 [Note] WSREP: Min available from gcache for CC from sst: 621214
Feb 13 23:17:22 DB_1 mysql-start[20324]: 2025-02-13 23:17:22 0 [Note] WSREP: 1.0 (DB_1): State transfer from 0.0 (DB_2) complete.
Feb 13 23:17:22 DB_1 mysql-start[20324]: 2025-02-13 23:17:22 0 [Note] WSREP: Shifting JOINER -> JOINED (TO: 679300)
Feb 13 23:17:22 DB_1 mysql-start[20324]: 2025-02-13 23:17:22 0 [Note] WSREP: Processing event queue:... 0.0% (0/24 events) complete.
Feb 13 23:17:22 DB_1 mysql-start[20324]: 2025-02-13 23:17:22 0 [Note] WSREP: Member 1.0 (DB_1) synced with group.
Feb 13 23:17:22 DB_1 mysql-start[20324]: 2025-02-13 23:17:22 0 [Note] WSREP: Processing event queue:... 100.0% (25/25 events) complete.
Feb 13 23:17:22 DB_1 mysql-start[20324]: 2025-02-13 23:17:22 0 [Note] WSREP: Shifting JOINED -> SYNCED (TO: 679300)
Feb 13 23:17:22 DB_1 mysql-start[20324]: 2025-02-13 23:17:22 2 [Note] WSREP: Server DB_1 synced with group
Feb 13 23:17:22 DB_1 mysql-start[20324]: 2025-02-13 23:17:22 2 [Note] WSREP: Server status change joined -> synced
Feb 13 23:17:22 DB_1 mysql-start[20324]: 2025-02-13 23:17:22 2 [Note] WSREP: Synchronized with group, ready for connections
Feb 13 23:17:22 DB_1 mysql-start[20324]: 2025-02-13 23:17:22 2 [Note] WSREP: wsrep_notify_cmd is not defined, skipping notification.
Feb 13 23:17:22 DB_1 mysql-post-start[20580]: Current state: Joining. Waiting for 1 second...
Feb 13 23:17:23 DB_1 mysql-post-start[20689]: /nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mysql: Deprecated program name. It will be removed in a future release, use '/nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mariadb' instead
Feb 13 23:17:23 DB_1 mysql-post-start[20580]: Node is synced
Feb 13 23:17:23 DB_1 mysql-post-start[20692]: /nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mysql: Deprecated program name. It will be removed in a future release, use '/nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mariadb' instead
Feb 13 23:17:24 DB_1 mysql-post-start[20694]: /nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mysql: Deprecated program name. It will be removed in a future release, use '/nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mariadb' instead
Feb 13 23:17:24 DB_1 mysql-post-start[20696]: /nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mysql: Deprecated program name. It will be removed in a future release, use '/nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mariadb' instead
Feb 13 23:17:24 DB_1 mysql-post-start[20698]: /nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mysql: Deprecated program name. It will be removed in a future release, use '/nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mariadb' instead
Feb 13 23:17:24 DB_1 mysql-post-start[20700]: /nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mysql: Deprecated program name. It will be removed in a future release, use '/nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mariadb' instead
Feb 13 23:17:25 DB_1 systemd[1]: Started MySQL Server.

```
