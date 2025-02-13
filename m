From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/services.mysql: fix wait for galera cluster sync to be done
Date: Thu, 13 Feb 2025 21:39:18 +0000
Message-ID: <381333.c2657765471@nixpkgs.nixlore.dev>
In-Reply-To: <381333@nixpkgs.nixlore.dev>
References: <381333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381333#issuecomment-2657765471
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# WIP because it now faild without init:
```
Feb 13 22:29:11 DB_1 mysql-start[1747]: Offset: 110650896
Feb 13 22:29:11 DB_1 mysql-start[1747]: Synced: 1
Feb 13 22:29:11 DB_1 mysql-start[1747]: 2025-02-13 22:29:11 0 [Note] WSREP: Recovering GCache ring buffer: version: 2, UUID: ab262b68-e4b4-11ef-b301-2fd85ce810cd, offset: 110650896
Feb 13 22:29:11 DB_1 mysql-start[1747]: 2025-02-13 22:29:11 0 [Note] WSREP: GCache::RingBuffer initial scan... 0.0% (0/134217752 bytes) complete.
Feb 13 22:29:11 DB_1 mysql-start[1747]: 2025-02-13 22:29:11 0 [Note] WSREP: GCache::RingBuffer initial scan... 100.0% (134217752/134217752 bytes) complete.
Feb 13 22:29:11 DB_1 mysql-start[1747]: 2025-02-13 22:29:11 0 [Note] WSREP: Recovering GCache ring buffer: found gapless sequence 617954-675041
Feb 13 22:29:11 DB_1 mysql-start[1747]: 2025-02-13 22:29:11 0 [Note] WSREP: GCache::RingBuffer unused buffers scan... 0.0% (0/134180256 bytes) complete.
Feb 13 22:29:11 DB_1 mysql-start[1747]: 2025-02-13 22:29:11 0 [Note] WSREP: GCache::RingBuffer unused buffers scan... 100.0% (134180256/134180256 bytes) complete.
Feb 13 22:29:11 DB_1 mysql-start[1747]: 2025-02-13 22:29:11 0 [Note] WSREP: Recovering GCache ring buffer: found 7/57095 locked buffers
Feb 13 22:29:11 DB_1 mysql-start[1747]: 2025-02-13 22:29:11 0 [Note] WSREP: Recovering GCache ring buffer: free space: 38960/134217728
Feb 13 22:29:15 DB_1 mysql-start[1747]: 2025-02-13 22:29:15 0 [Note] WSREP: Passing config to GCS: base_dir = /var/lib/mysql/; base_host = 10.10.10.4; base_port = 4567; cert.log_conflicts = no; cert.optimistic_pa = yes; debug = no; evs.auto_evict = 0; evs.delay_margin = PT1S; evs.delayed_keep_period = PT30S; evs.inactive_check_period = PT0.5S; evs.inactive_timeout = PT15S; evs.join_retrans_period = PT1S; evs.max_install_timeouts = 3; evs.send_window = 4; evs.stats_report_period = PT1M; evs.suspect_timeout = PT5S; evs.user_send_window = 2; evs.view_forget_timeout = PT24H; gcache.dir = /var/lib/mysql/; gcache.keep_pages_size = 0; gcache.mem_size = 0; gcache.name = galera.cache; gcache.page_size = 128M; gcache.recover = yes; gcache.size = 128M; gcomm.thread_prio = ; gcs.fc_debug = 0; gcs.fc_factor = 1.0; gcs.fc_limit = 16; gcs.fc_master_slave = no; gcs.fc_single_primary = no; gcs.max_packet_size = 64500; gcs.max_throttle = 0.25; gcs.recv_q_hard_limit = 9223372036854775807; gcs.recv_q_soft_limit = 0.25; gcs.sync_donor = no; gmcast.segment = 0; gmcast.version = 0; pc.announce_ti
Feb 13 22:29:15 DB_1 mysql-start[1747]: 2025-02-13 22:29:15 0 [Note] WSREP: Service thread queue flushed.
Feb 13 22:29:15 DB_1 mysql-start[1747]: 2025-02-13 22:29:15 0 [Note] WSREP: ####### Assign initial position for certification: ab262b68-e4b4-11ef-b301-2fd85ce810cd:675041, protocol version: -1
Feb 13 22:29:15 DB_1 mysql-start[1747]: 2025-02-13 22:29:15 0 [Note] WSREP: Start replication
Feb 13 22:29:15 DB_1 mysql-start[1747]: 2025-02-13 22:29:15 0 [Note] WSREP: Connecting with bootstrap option: 0
Feb 13 22:29:15 DB_1 mysql-start[1747]: 2025-02-13 22:29:15 0 [Note] WSREP: Setting GCS initial position to ab262b68-e4b4-11ef-b301-2fd85ce810cd:675041
Feb 13 22:29:15 DB_1 mysql-start[1747]: 2025-02-13 22:29:15 0 [Note] WSREP: protonet asio version 0
Feb 13 22:29:15 DB_1 mysql-start[1747]: 2025-02-13 22:29:15 0 [Note] WSREP: Using CRC-32C for message checksums.
Feb 13 22:29:15 DB_1 mysql-start[1747]: 2025-02-13 22:29:15 0 [Note] WSREP: backend: asio
Feb 13 22:29:15 DB_1 mysql-start[1747]: 2025-02-13 22:29:15 0 [Note] WSREP: gcomm thread scheduling priority set to other:0
Feb 13 22:29:15 DB_1 mysql-start[1747]: 2025-02-13 22:29:15 0 [Note] WSREP: access file(/var/lib/mysql//gvwstate.dat) failed(No such file or directory)
Feb 13 22:29:15 DB_1 mysql-start[1747]: 2025-02-13 22:29:15 0 [Note] WSREP: restore pc from disk failed
Feb 13 22:29:15 DB_1 mysql-start[1747]: 2025-02-13 22:29:15 0 [Note] WSREP: GMCast version 0
Feb 13 22:29:15 DB_1 mysql-start[1747]: 2025-02-13 22:29:15 0 [Note] WSREP: (93580ebb-9088, 'tcp://0.0.0.0:4567') listening at tcp://0.0.0.0:4567
Feb 13 22:29:15 DB_1 mysql-start[1747]: 2025-02-13 22:29:15 0 [Note] WSREP: (93580ebb-9088, 'tcp://0.0.0.0:4567') multicast: , ttl: 1
Feb 13 22:29:15 DB_1 mysql-start[1747]: 2025-02-13 22:29:15 0 [Note] WSREP: EVS version 1
Feb 13 22:29:15 DB_1 mysql-start[1747]: 2025-02-13 22:29:15 0 [Note] WSREP: gcomm: connecting to group 'galera_cluster', peer '10.10.10.4:,10.10.10.5:,10.10.10.6:'
Feb 13 22:29:15 DB_1 mysql-start[1747]: 2025-02-13 22:29:15 0 [Note] WSREP: (93580ebb-9088, 'tcp://0.0.0.0:4567') Found matching local endpoint for a connection, blacklisting address tcp://10.10.10.4:4567
Feb 13 22:29:15 DB_1 mysql-start[1747]: 2025-02-13 22:29:15 0 [Note] WSREP: (93580ebb-9088, 'tcp://0.0.0.0:4567') connection established to ee2b4268-ef23 tcp://10.10.10.6:4567
Feb 13 22:29:15 DB_1 mysql-start[1747]: 2025-02-13 22:29:15 0 [Note] WSREP: (93580ebb-9088, 'tcp://0.0.0.0:4567') connection established to 172524d0-aa65 tcp://10.10.10.5:4567
Feb 13 22:29:16 DB_1 mysql-start[1747]: 2025-02-13 22:29:16 0 [Note] WSREP: EVS version upgrade 0 -> 1
Feb 13 22:29:16 DB_1 mysql-start[1747]: 2025-02-13 22:29:16 0 [Note] WSREP: declaring 172524d0-aa65 at tcp://10.10.10.5:4567 stable
Feb 13 22:29:16 DB_1 mysql-start[1747]: 2025-02-13 22:29:16 0 [Note] WSREP: declaring ee2b4268-ef23 at tcp://10.10.10.6:4567 stable
Feb 13 22:29:16 DB_1 mysql-start[1747]: 2025-02-13 22:29:16 0 [Note] WSREP: PC protocol upgrade 0 -> 1
Feb 13 22:29:16 DB_1 mysql-start[1747]: 2025-02-13 22:29:16 0 [Note] WSREP: Node 172524d0-aa65 state prim
Feb 13 22:29:17 DB_1 mysql-start[1747]: 2025-02-13 22:29:17 0 [Note] WSREP: view(view_id(PRIM,172524d0-aa65,76) memb {
Feb 13 22:29:17 DB_1 mysql-start[1747]:         172524d0-aa65,0
Feb 13 22:29:17 DB_1 mysql-start[1747]:         93580ebb-9088,0
Feb 13 22:29:17 DB_1 mysql-start[1747]:         ee2b4268-ef23,0
Feb 13 22:29:17 DB_1 mysql-start[1747]: } joined {
Feb 13 22:29:17 DB_1 mysql-start[1747]: } left {
Feb 13 22:29:17 DB_1 mysql-start[1747]: } partitioned {
Feb 13 22:29:17 DB_1 mysql-start[1747]: })
Feb 13 22:29:17 DB_1 mysql-start[1747]: 2025-02-13 22:29:17 0 [Note] WSREP: save pc into disk
Feb 13 22:29:18 DB_1 mysql-start[1747]: 2025-02-13 22:29:18 0 [Note] WSREP: gcomm: connected
Feb 13 22:29:18 DB_1 mysql-start[1747]: 2025-02-13 22:29:18 0 [Note] WSREP: Changing maximum packet size to 64500, resulting msg size: 32636
Feb 13 22:29:18 DB_1 mysql-start[1747]: 2025-02-13 22:29:18 0 [Note] WSREP: Shifting CLOSED -> OPEN (TO: 0)
Feb 13 22:29:18 DB_1 mysql-start[1747]: 2025-02-13 22:29:18 0 [Note] WSREP: Opened channel 'galera_cluster'
Feb 13 22:29:18 DB_1 mysql-start[1747]: 2025-02-13 22:29:18 0 [Note] WSREP: New COMPONENT: primary = yes, bootstrap = no, my_idx = 1, memb_num = 3
Feb 13 22:29:18 DB_1 mysql-start[1747]: 2025-02-13 22:29:18 0 [Note] WSREP: STATE EXCHANGE: Waiting for state UUID.
Feb 13 22:29:18 DB_1 mysql-start[1747]: 2025-02-13 22:29:18 0 [Note] WSREP: STATE EXCHANGE: sent state msg: 949bc5b5-ea51-11ef-b160-36bbd9265b52
Feb 13 22:29:18 DB_1 mysql-start[1747]: 2025-02-13 22:29:18 0 [Note] WSREP: STATE EXCHANGE: got state msg: 949bc5b5-ea51-11ef-b160-36bbd9265b52 from 0 (DB_2)
Feb 13 22:29:18 DB_1 mysql-start[1747]: 2025-02-13 22:29:18 0 [Note] WSREP: STATE EXCHANGE: got state msg: 949bc5b5-ea51-11ef-b160-36bbd9265b52 from 2 (DB_3)
Feb 13 22:29:18 DB_1 mysql-start[1747]: 2025-02-13 22:29:18 0 [Note] WSREP: Initializing config service v1
Feb 13 22:29:18 DB_1 mysql-start[1747]: 2025-02-13 22:29:18 2 [Note] WSREP: Starting rollbacker thread 2
Feb 13 22:29:18 DB_1 mysql-start[1747]: 2025-02-13 22:29:18 1 [Note] WSREP: Starting applier thread 1
Feb 13 22:29:18 DB_1 mysql-start[1747]: 2025-02-13 22:29:18 0 [Note] WSREP: Deinitializing config service v1
Feb 13 22:29:18 DB_1 mysql-start[1747]: 2025-02-13 22:29:18 0 [Note] WSREP: STATE EXCHANGE: got state msg: 949bc5b5-ea51-11ef-b160-36bbd9265b52 from 1 (DB_1)
Feb 13 22:29:18 DB_1 mysql-start[1747]: 2025-02-13 22:29:18 0 [Note] WSREP: Quorum results:
Feb 13 22:29:18 DB_1 mysql-start[1747]:         version    = 6,
Feb 13 22:29:18 DB_1 mysql-start[1747]:         component  = PRIMARY,
Feb 13 22:29:18 DB_1 mysql-start[1747]:         conf_id    = 66,
Feb 13 22:29:18 DB_1 mysql-start[1747]:         members    = 2/3 (joined/total),
Feb 13 22:29:18 DB_1 mysql-start[1747]:         act_id     = 675184,
Feb 13 22:29:18 DB_1 mysql-start[1747]:         last_appl. = 675041,
Feb 13 22:29:18 DB_1 mysql-start[1747]:         protocols  = 4/11/4 (gcs/repl/appl),
Feb 13 22:29:18 DB_1 mysql-start[1747]:         vote policy= 0,
Feb 13 22:29:18 DB_1 mysql-start[1747]:         group UUID = ab262b68-e4b4-11ef-b301-2fd85ce810cd
Feb 13 22:29:18 DB_1 mysql-start[1747]: 2025-02-13 22:29:18 0 [Note] WSREP: Flow-control interval: [28, 28]
Feb 13 22:29:18 DB_1 mysql-start[1747]: 2025-02-13 22:29:18 0 [Note] WSREP: Shifting OPEN -> PRIMARY (TO: 675185)
Feb 13 22:29:18 DB_1 mysql-start[1747]: 2025-02-13 22:29:18 1 [Note] WSREP: ####### processing CC 675185, local, ordered
Feb 13 22:29:18 DB_1 mysql-start[1747]: 2025-02-13 22:29:18 1 [Note] WSREP: Process first view: ab262b68-e4b4-11ef-b301-2fd85ce810cd my uuid: 93580ebb-ea51-11ef-9088-7f91c5179652
Feb 13 22:29:18 DB_1 mysql-start[1747]: 2025-02-13 22:29:18 1 [Note] WSREP: Server DB_1 connected to cluster at position ab262b68-e4b4-11ef-b301-2fd85ce810cd:675185 with ID 93580ebb-ea51-11ef-9088-7f91c5179652
Feb 13 22:29:18 DB_1 mysql-start[1747]: 2025-02-13 22:29:18 1 [Note] WSREP: Server status change disconnected -> connected
Feb 13 22:29:18 DB_1 mysql-start[1747]: 2025-02-13 22:29:18 1 [Note] WSREP: ####### My UUID: 93580ebb-ea51-11ef-9088-7f91c5179652
Feb 13 22:29:18 DB_1 mysql-start[1747]: 2025-02-13 22:29:18 1 [Note] WSREP: Cert index reset to 00000000-0000-0000-0000-000000000000:-1 (proto: 11), state transfer needed: yes
Feb 13 22:29:18 DB_1 mysql-start[1747]: 2025-02-13 22:29:18 0 [Note] WSREP: Service thread queue flushed.
Feb 13 22:29:18 DB_1 mysql-start[1747]: 2025-02-13 22:29:18 1 [Note] WSREP: ####### Assign initial position for certification: 00000000-0000-0000-0000-000000000000:-1, protocol version: -1
Feb 13 22:29:18 DB_1 mysql-start[1747]: 2025-02-13 22:29:18 1 [Note] WSREP: State transfer required:
Feb 13 22:29:18 DB_1 mysql-start[1747]:         Group state: ab262b68-e4b4-11ef-b301-2fd85ce810cd:675185
Feb 13 22:29:18 DB_1 mysql-start[1747]:         Local state: ab262b68-e4b4-11ef-b301-2fd85ce810cd:675041
Feb 13 22:29:18 DB_1 mysql-start[1747]: 2025-02-13 22:29:18 1 [Note] WSREP: Server status change connected -> joiner
Feb 13 22:29:18 DB_1 mysql-start[1747]: 2025-02-13 22:29:18 0 [Note] WSREP: Joiner monitor thread started to monitor
Feb 13 22:29:18 DB_1 mysql-start[1747]: 2025-02-13 22:29:18 0 [Note] WSREP: Running: 'wsrep_sst_rsync --role 'joiner' --address '10.10.10.4' --datadir '/var/lib/mysql/' --defaults-file '/nix/store/jyh9f83b0zkirx7gqk07jbrp1cqzl1pr-my.cnf' --parent 1747 --progress 0 --mysqld-args --defaults-file=/etc/my.cnf --user=mysql --datadir=/var/lib/mysql --basedir=/nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5'
Feb 13 22:29:18 DB_1 mysql-start[1760]: WSREP_SST: [INFO] rsync SST started on joiner (20250213 22:29:18.240)
Feb 13 22:29:18 DB_1 mysql-start[1760]: WSREP_SST: [INFO] 'ss' is selected as a socket information utility. (20250213 22:29:18.387)
Feb 13 22:29:18 DB_1 mysql-start[1881]: Cannot open netlink socket: Address family not supported by protocol
Feb 13 22:29:18 DB_1 rsyncd[1884]: rsyncd version 3.4.1 starting, listening on port 4444
Feb 13 22:29:18 DB_1 mysql-start[1747]: 2025-02-13 22:29:18 1 [Note] WSREP: ####### IST uuid:ab262b68-e4b4-11ef-b301-2fd85ce810cd f: 675042, l: 675185, STRv: 3
Feb 13 22:29:18 DB_1 mysql-start[1747]: 2025-02-13 22:29:18 1 [Note] WSREP: IST receiver addr using tcp://10.10.10.4:4568
Feb 13 22:29:18 DB_1 mysql-start[1747]: 2025-02-13 22:29:18 1 [Note] WSREP: Prepared IST receiver for 675042-675185, listening at: tcp://10.10.10.4:4568
Feb 13 22:29:19 DB_1 mysql-start[1747]: 2025-02-13 22:29:19 0 [Note] WSREP: (93580ebb-9088, 'tcp://0.0.0.0:4567') turning message relay requesting off
Feb 13 22:29:37 DB_1 mysql-start[1747]: 2025-02-13 22:29:37 0 [Note] WSREP: Member 1.0 (DB_1) requested state transfer from '*any*'. Selected 0.0 (DB_2)(SYNCED) as donor.
Feb 13 22:29:37 DB_1 mysql-start[1747]: 2025-02-13 22:29:37 0 [Note] WSREP: Shifting PRIMARY -> JOINER (TO: 675195)
Feb 13 22:29:37 DB_1 mysql-start[1747]: 2025-02-13 22:29:37 1 [Note] WSREP: Requesting state transfer: success, donor: 0
Feb 13 22:29:56 DB_1 rsyncd[2056]: name lookup failed for 10.10.10.5: Name or service not known
Feb 13 22:29:56 DB_1 rsyncd[2056]: connect from UNKNOWN (10.10.10.5)
Feb 13 22:29:56 DB_1 rsyncd[2056]: rsync allowed access on module rsync_sst from UNKNOWN (10.10.10.5)
Feb 13 22:29:56 DB_1 rsyncd[2056]: rsync to rsync_sst/ from UNKNOWN (10.10.10.5)
Feb 13 22:29:56 DB_1 rsyncd[2056]: receiving file list
Feb 13 22:29:56 DB_1 mysql-start[1747]: 2025-02-13 22:29:56 0 [Note] WSREP: 0.0 (DB_2): State transfer to 1.0 (DB_1) complete.
Feb 13 22:29:56 DB_1 mysql-start[1747]: 2025-02-13 22:29:56 0 [Note] WSREP: Member 0.0 (DB_2) synced with group.
Feb 13 22:29:56 DB_1 rsyncd[2056]: sent 48 bytes  received 198 bytes  total size 53
Feb 13 22:29:56 DB_1 mysql-start[1760]: WSREP_SST: [INFO] Galera co-ords from recovery: ab262b68-e4b4-11ef-b301-2fd85ce810cd:675041 0 (20250213 22:29:56.769)
Feb 13 22:29:56 DB_1 mysql-start[1760]: WSREP_SST: [INFO] rsync IST completed on joiner (20250213 22:29:56.771)
Feb 13 22:29:56 DB_1 mysql-start[1760]: WSREP_SST: [INFO] Joiner cleanup: rsync PID=1884, stunnel PID=0 (20250213 22:29:56.775)
Feb 13 22:29:57 DB_1 rsyncd[1884]: sent 0 bytes  received 0 bytes  total size 0
Feb 13 22:29:57 DB_1 mysql-start[1760]: WSREP_SST: [INFO] Joiner cleanup done. (20250213 22:29:57.342)
Feb 13 22:29:57 DB_1 mysql-start[1747]: 2025-02-13 22:29:57 3 [Note] WSREP: SST received
Feb 13 22:29:57 DB_1 mysql-start[1747]: 2025-02-13 22:29:57 3 [Note] WSREP: Server status change joiner -> initializing
Feb 13 22:29:57 DB_1 mysql-start[1747]: 2025-02-13 22:29:57 0 [Note] InnoDB: Compressed tables use zlib 1.3.1
Feb 13 22:29:57 DB_1 mysql-start[1747]: 2025-02-13 22:29:57 0 [Note] InnoDB: Number of transaction pools: 1
Feb 13 22:29:57 DB_1 mysql-start[1747]: 2025-02-13 22:29:57 0 [Note] InnoDB: Using generic crc32 instructions
Feb 13 22:29:57 DB_1 mysql-start[1747]: 2025-02-13 22:29:57 0 [Note] InnoDB: Using liburing
Feb 13 22:29:57 DB_1 mysql-start[1747]: 2025-02-13 22:29:57 0 [Note] InnoDB: Initializing buffer pool, total size = 0.750GiB, chunk size = 12.000MiB
Feb 13 22:29:57 DB_1 mysql-start[1747]: 2025-02-13 22:29:57 0 [Note] InnoDB: Initialized memory pressure event listener
Feb 13 22:29:57 DB_1 mysql-start[1747]: 2025-02-13 22:29:57 0 [Note] InnoDB: Completed initialization of buffer pool
Feb 13 22:29:57 DB_1 mysql-start[1747]: 2025-02-13 22:29:57 0 [Note] InnoDB: Buffered log writes (block size=512 bytes)
Feb 13 22:29:57 DB_1 mysql-start[1747]: 2025-02-13 22:29:57 0 [Note] InnoDB: End of log at LSN=53504356515
Feb 13 22:29:57 DB_1 mysql-start[1747]: 2025-02-13 22:29:57 0 [Note] InnoDB: Opened 3 undo tablespaces
Feb 13 22:29:57 DB_1 mysql-start[1747]: 2025-02-13 22:29:57 0 [Note] InnoDB: 128 rollback segments in 3 undo tablespaces are active.
Feb 13 22:29:57 DB_1 mysql-start[1747]: 2025-02-13 22:29:57 0 [Note] InnoDB: Setting file './ibtmp1' size to 12.000MiB. Physically writing the file full; Please wait ...
Feb 13 22:29:57 DB_1 mysql-start[1747]: 2025-02-13 22:29:57 0 [Note] InnoDB: File './ibtmp1' size is now 12.000MiB.
Feb 13 22:29:57 DB_1 mysql-start[1747]: 2025-02-13 22:29:57 0 [Note] InnoDB: log sequence number 53504356515; transaction id 15551170
Feb 13 22:29:57 DB_1 mysql-start[1747]: 2025-02-13 22:29:57 0 [Note] Plugin 'FEEDBACK' is disabled.
Feb 13 22:29:57 DB_1 mysql-start[1747]: 2025-02-13 22:29:57 0 [Note] InnoDB: Loading buffer pool(s) from /var/lib/mysql/ib_buffer_pool
Feb 13 22:29:57 DB_1 mysql-start[1747]: 2025-02-13 22:29:57 0 [Warning] 'innodb-buffer-pool-instances' was removed. It does nothing now and exists only for compatibility with old my.cnf files.
Feb 13 22:29:57 DB_1 mysql-start[1747]: 2025-02-13 22:29:57 0 [Note] Server socket created on IP: '0.0.0.0'.
Feb 13 22:30:00 DB_1 mysql-start[1747]: 2025-02-13 22:30:00 0 [Note] InnoDB: Checksum mismatch in datafile: ./mysql/time_zone_transition.ibd, Space ID: 339, Flags: 21
Feb 13 22:30:00 DB_1 mysql-start[1747]: 2025-02-13 22:30:00 0 [ERROR] InnoDB: Could not find a valid tablespace file for mysql/time_zone_transition. Please refer to https://mariadb.com/kb/en/innodb-data-dictionary-troubleshooting/ for how to resolve the issue.
Feb 13 22:30:00 DB_1 mysql-start[1747]: 2025-02-13 22:30:00 0 [Warning] Can't open and lock time zone table: Got error 194 "Tablespace is missing for a table" from storage engine InnoDB trying to live without them
Feb 13 22:30:00 DB_1 mysql-start[1747]: 2025-02-13 22:30:00 0 [Note] mysqld: Event Scheduler: Loaded 0 events
Feb 13 22:30:00 DB_1 mysql-start[1747]: 2025-02-13 22:30:00 0 [Note] WSREP: wsrep_init_schema_and_SR (nil)
Feb 13 22:30:02 DB_1 mysql-start[1747]: 2025-02-13 22:30:02 0 [Note] InnoDB: Buffer pool(s) load completed at 250213 22:30:02
Feb 13 22:30:02 DB_1 mysql-start[1747]: 2025-02-13 22:30:02 0 [Note] WSREP: Server initialized
Feb 13 22:30:02 DB_1 mysql-start[1747]: 2025-02-13 22:30:02 0 [Note] WSREP: Server status change initializing -> initialized
Feb 13 22:30:02 DB_1 mysql-start[1747]: 2025-02-13 22:30:02 3 [Note] WSREP: Recovered position from storage: ab262b68-e4b4-11ef-b301-2fd85ce810cd:675041
Feb 13 22:30:02 DB_1 mysql-start[1747]: 2025-02-13 22:30:02 3 [Note] WSREP: Recovered view from SST:
Feb 13 22:30:02 DB_1 mysql-start[1747]:   id: ab262b68-e4b4-11ef-b301-2fd85ce810cd:675029
Feb 13 22:30:02 DB_1 mysql-start[1747]:   status: primary
Feb 13 22:30:02 DB_1 mysql-start[1747]:   protocol_version: 4
Feb 13 22:30:02 DB_1 mysql-start[1747]:   capabilities: MULTI-MASTER, CERTIFICATION, PARALLEL_APPLYING, REPLAY, ISOLATION, PAUSE, CAUSAL_READ, INCREMENTAL_WS, UNORDERED, PREORDERED, STREAMING, NBO
Feb 13 22:30:02 DB_1 mysql-start[1747]:   final: no
Feb 13 22:30:02 DB_1 mysql-start[1747]:   own_index: -1
Feb 13 22:30:02 DB_1 mysql-start[1747]:   members(3):
Feb 13 22:30:02 DB_1 mysql-start[1747]:         0: 172524d0-ea51-11ef-aa65-37687959ae8f, DB_2
Feb 13 22:30:02 DB_1 mysql-start[1747]:         1: 326780c2-ea51-11ef-84d8-06ba33ce442e, DB_1
Feb 13 22:30:02 DB_1 mysql-start[1747]:         2: ee2b4268-e8d2-11ef-ef23-fb7373fb82b6, DB_3
Feb 13 22:30:02 DB_1 mysql-start[1747]: 2025-02-13 22:30:02 3 [Note] WSREP: wsrep_notify_cmd is not defined, skipping notification.
Feb 13 22:30:02 DB_1 mysql-start[1747]: 2025-02-13 22:30:02 6 [Note] WSREP: Recovered cluster id ab262b68-e4b4-11ef-b301-2fd85ce810cd
Feb 13 22:30:02 DB_1 mysql-start[1747]: 2025-02-13 22:30:02 3 [Note] WSREP: SST received: ab262b68-e4b4-11ef-b301-2fd85ce810cd:675041
Feb 13 22:30:02 DB_1 mysql-start[1747]: 2025-02-13 22:30:02 3 [Note] WSREP: SST succeeded for position ab262b68-e4b4-11ef-b301-2fd85ce810cd:675041
Feb 13 22:30:02 DB_1 mysql-start[1747]: 2025-02-13 22:30:02 0 [Note] WSREP: Joiner monitor thread ended with total time 44 sec
Feb 13 22:30:02 DB_1 mysql-start[1747]: 2025-02-13 22:30:02 1 [Note] WSREP: Installed new state from SST: ab262b68-e4b4-11ef-b301-2fd85ce810cd:675041
Feb 13 22:30:02 DB_1 mysql-start[1747]: 2025-02-13 22:30:02 0 [Note] /nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mysqld: ready for connections.
Feb 13 22:30:02 DB_1 mysql-start[1747]: Version: '11.4.5-MariaDB'  socket: '/run/mysqld/mysqld.sock'  port: 3306  MariaDB Server
Feb 13 22:30:02 DB_1 mysql-start[1747]: 2025-02-13 22:30:02 1 [Note] WSREP: Receiving IST: 144 writesets, seqnos 675042-675185
Feb 13 22:30:02 DB_1 mysql-start[1747]: 2025-02-13 22:30:02 0 [Note] WSREP: ####### IST applying starts with 675042
Feb 13 22:30:02 DB_1 mysql-start[1747]: 2025-02-13 22:30:02 0 [Note] WSREP: ####### IST current seqno initialized to 675031
Feb 13 22:30:02 DB_1 mysql-start[1747]: 2025-02-13 22:30:02 0 [Note] WSREP: Receiving IST... 0.0% (0/155 events) complete.
Feb 13 22:30:02 DB_1 mysql-start[1747]: 2025-02-13 22:30:02 0 [Note] WSREP: IST preload starting at 675031
Feb 13 22:30:02 DB_1 mysql-start[1747]: 2025-02-13 22:30:02 0 [Note] WSREP: Service thread queue flushed.
Feb 13 22:30:02 DB_1 mysql-start[1747]: 2025-02-13 22:30:02 0 [Note] WSREP: ####### Assign initial position for certification: 00000000-0000-0000-0000-000000000000:675030, protocol version: 6
Feb 13 22:30:02 DB_1 mysql-start[1747]: 2025-02-13 22:30:02 0 [Note] WSREP: REPL Protocols: 11 (6)
Feb 13 22:30:02 DB_1 mysql-start[1747]: 2025-02-13 22:30:02 0 [Note] WSREP: ####### Adjusting cert position: 675041 -> 675042
Feb 13 22:30:02 DB_1 mysql-start[1747]: 2025-02-13 22:30:02 0 [Note] WSREP: Service thread queue flushed.
Feb 13 22:30:02 DB_1 mysql-start[1747]: 2025-02-13 22:30:02 0 [Note] WSREP: Lowest cert index boundary for CC from ist: 675031
Feb 13 22:30:02 DB_1 mysql-start[1747]: 2025-02-13 22:30:02 0 [Note] WSREP: Min available from gcache for CC from ist: 618094
Feb 13 22:30:02 DB_1 mysql-start[1747]: 2025-02-13 22:30:02 1 [Note] WSREP: ================================================
Feb 13 22:30:02 DB_1 mysql-start[1747]: View:
Feb 13 22:30:02 DB_1 mysql-start[1747]:   id: ab262b68-e4b4-11ef-b301-2fd85ce810cd:675042
Feb 13 22:30:02 DB_1 mysql-start[1747]:   status: primary
Feb 13 22:30:02 DB_1 mysql-start[1747]:   protocol_version: 4
Feb 13 22:30:02 DB_1 mysql-start[1747]:   capabilities: MULTI-MASTER, CERTIFICATION, PARALLEL_APPLYING, REPLAY, ISOLATION, PAUSE, CAUSAL_READ, INCREMENTAL_WS, UNORDERED, PREORDERED, STREAMING, NBO
Feb 13 22:30:02 DB_1 mysql-start[1747]:   final: no
Feb 13 22:30:02 DB_1 mysql-start[1747]:   own_index: -1
Feb 13 22:30:02 DB_1 mysql-start[1747]:   members(2):
Feb 13 22:30:02 DB_1 mysql-start[1747]:         0: 172524d0-ea51-11ef-aa65-37687959ae8f, DB_2
Feb 13 22:30:02 DB_1 mysql-start[1747]:         1: ee2b4268-e8d2-11ef-ef23-fb7373fb82b6, DB_3
Feb 13 22:30:02 DB_1 mysql-start[1747]: =================================================
Feb 13 22:30:02 DB_1 mysql-start[1747]: 2025-02-13 22:30:02 1 [Note] WSREP: wsrep_notify_cmd is not defined, skipping notification.
Feb 13 22:30:02 DB_1 systemd-timesyncd[1089]: Network configuration changed, trying to establish connection.
Feb 13 22:30:02 DB_1 systemd-timesyncd[1089]: Network configuration changed, trying to establish connection.
Feb 13 22:30:02 DB_1 systemd-timesyncd[1089]: Contacted time server [2003:a:87f:c37c::3]:123 (2.nixos.pool.ntp.org).
Feb 13 22:30:02 DB_1 mysql-post-start[2178]: /nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mysql: Deprecated program name. It will be removed in a future release, use '/nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mariadb' instead
Feb 13 22:30:02 DB_1 mysql-post-start[2178]: --------------
Feb 13 22:30:02 DB_1 mysql-post-start[2178]: CREATE USER IF NOT EXISTS 'bitwarden'@'localhost' IDENTIFIED WITH unix_socket
Feb 13 22:30:02 DB_1 mysql-post-start[2178]: --------------
Feb 13 22:30:02 DB_1 mysql-post-start[2178]: ERROR 1047 (08S01) at line 1: WSREP has not yet prepared node for application use
Feb 13 22:30:02 DB_1 systemd[1]: mysql.service: Control process exited, code=exited, status=1/FAILURE
Feb 13 22:30:02 DB_1 mysql-start[1747]: 2025-02-13 22:30:02 0 [Note] /nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mysqld (initiated by: unknown): Normal shutdown
Feb 13 22:30:02 DB_1 mysql-start[1747]: 2025-02-13 22:30:02 0 [Note] WSREP: Shutdown replication
Feb 13 22:30:02 DB_1 mysql-start[1747]: 2025-02-13 22:30:02 0 [Note] WSREP: Server status change initialized -> disconnecting
Feb 13 22:30:02 DB_1 mysql-start[1747]: 2025-02-13 22:30:02 0 [Note] WSREP: Closing send monitor...
Feb 13 22:30:02 DB_1 mysql-start[1747]: 2025-02-13 22:30:02 0 [Note] WSREP: Closed send monitor.
Feb 13 22:30:02 DB_1 mysql-start[1747]: 2025-02-13 22:30:02 0 [Note] WSREP: gcomm: terminating thread
Feb 13 22:30:02 DB_1 mysql-start[1747]: 2025-02-13 22:30:02 0 [Note] WSREP: gcomm: joining thread
Feb 13 22:30:02 DB_1 mysql-start[1747]: 2025-02-13 22:30:02 0 [Note] WSREP: gcomm: closing backend
Feb 13 22:30:02 DB_1 mysql-start[1747]: 2025-02-13 22:30:02 0 [Note] WSREP: view(view_id(NON_PRIM,172524d0-aa65,76) memb {
Feb 13 22:30:02 DB_1 mysql-start[1747]:         93580ebb-9088,0
Feb 13 22:30:02 DB_1 mysql-start[1747]: } joined {
Feb 13 22:30:02 DB_1 mysql-start[1747]: } left {
Feb 13 22:30:02 DB_1 mysql-start[1747]: } partitioned {
Feb 13 22:30:02 DB_1 mysql-start[1747]:         172524d0-aa65,0
Feb 13 22:30:02 DB_1 mysql-start[1747]:         ee2b4268-ef23,0
Feb 13 22:30:02 DB_1 mysql-start[1747]: })
Feb 13 22:30:02 DB_1 mysql-start[1747]: 2025-02-13 22:30:02 0 [Note] WSREP: PC protocol downgrade 1 -> 0
Feb 13 22:30:02 DB_1 mysql-start[1747]: 2025-02-13 22:30:02 0 [Note] WSREP: view((empty))
Feb 13 22:30:02 DB_1 mysql-start[1747]: 2025-02-13 22:30:02 0 [Note] WSREP: gcomm: closed
Feb 13 22:30:02 DB_1 mysql-start[1747]: 2025-02-13 22:30:02 0 [Note] WSREP: New COMPONENT: primary = no, bootstrap = no, my_idx = 0, memb_num = 1
Feb 13 22:30:02 DB_1 mysql-start[1747]: 2025-02-13 22:30:02 0 [Note] WSREP: Flow-control interval: [16, 16]
Feb 13 22:30:02 DB_1 mysql-start[1747]: 2025-02-13 22:30:02 0 [Note] WSREP: Received NON-PRIMARY.
Feb 13 22:30:02 DB_1 mysql-start[1747]: 2025-02-13 22:30:02 0 [Note] WSREP: Shifting JOINER -> OPEN (TO: 675228)
Feb 13 22:30:02 DB_1 mysql-start[1747]: 2025-02-13 22:30:02 0 [Note] WSREP: New SELF-LEAVE.
Feb 13 22:30:02 DB_1 mysql-start[1747]: 2025-02-13 22:30:02 0 [Note] WSREP: Flow-control interval: [0, 0]
Feb 13 22:30:02 DB_1 mysql-start[1747]: 2025-02-13 22:30:02 0 [Note] WSREP: Received SELF-LEAVE. Closing connection.
Feb 13 22:30:02 DB_1 mysql-start[1747]: 2025-02-13 22:30:02 0 [Note] WSREP: Shifting OPEN -> CLOSED (TO: 675228)
Feb 13 22:30:02 DB_1 mysql-start[1747]: 2025-02-13 22:30:02 0 [Note] WSREP: RECV thread exiting 0: Success
Feb 13 22:30:02 DB_1 mysql-start[1747]: 2025-02-13 22:30:02 0 [Note] WSREP: recv_thread() joined.
Feb 13 22:30:02 DB_1 mysql-start[1747]: 2025-02-13 22:30:02 0 [Note] WSREP: Closing send queue.
Feb 13 22:30:02 DB_1 mysql-start[1747]: 2025-02-13 22:30:02 0 [Note] WSREP: Closing receive queue.
Feb 13 22:30:03 DB_1 mysql-start[1747]: 2025-02-13 22:30:03 0 [Note] WSREP: REPL Protocols: 11 (6)
Feb 13 22:30:03 DB_1 mysql-start[1747]: 2025-02-13 22:30:03 0 [Note] WSREP: ####### Adjusting cert position: 675184 -> 675185
Feb 13 22:30:03 DB_1 mysql-start[1747]: 2025-02-13 22:30:03 0 [Note] WSREP: Service thread queue flushed.
Feb 13 22:30:03 DB_1 mysql-start[1747]: 2025-02-13 22:30:03 0 [Note] WSREP: Lowest cert index boundary for CC from ist: 675031
Feb 13 22:30:03 DB_1 mysql-start[1747]: 2025-02-13 22:30:03 0 [Note] WSREP: Min available from gcache for CC from ist: 618397
Feb 13 22:30:03 DB_1 mysql-start[1747]: 2025-02-13 22:30:03 0 [Note] WSREP: Receiving IST... 100.0% (155/155 events) complete.
Feb 13 22:30:03 DB_1 mysql-start[1747]: 2025-02-13 22:30:03 1 [Note] WSREP: ================================================
Feb 13 22:30:03 DB_1 mysql-start[1747]: View:
Feb 13 22:30:03 DB_1 mysql-start[1747]:   id: ab262b68-e4b4-11ef-b301-2fd85ce810cd:675185
Feb 13 22:30:03 DB_1 mysql-start[1747]:   status: primary
Feb 13 22:30:03 DB_1 mysql-start[1747]:   protocol_version: 4
Feb 13 22:30:03 DB_1 mysql-start[1747]:   capabilities: MULTI-MASTER, CERTIFICATION, PARALLEL_APPLYING, REPLAY, ISOLATION, PAUSE, CAUSAL_READ, INCREMENTAL_WS, UNORDERED, PREORDERED, STREAMING, NBO
Feb 13 22:30:03 DB_1 mysql-start[1747]:   final: no
Feb 13 22:30:03 DB_1 mysql-start[1747]:   own_index: 1
Feb 13 22:30:03 DB_1 mysql-start[1747]:   members(3):
Feb 13 22:30:03 DB_1 mysql-start[1747]:         0: 172524d0-ea51-11ef-aa65-37687959ae8f, DB_2
Feb 13 22:30:03 DB_1 mysql-start[1747]:         1: 93580ebb-ea51-11ef-9088-7f91c5179652, DB_1
Feb 13 22:30:03 DB_1 mysql-start[1747]:         2: ee2b4268-e8d2-11ef-ef23-fb7373fb82b6, DB_3
Feb 13 22:30:03 DB_1 mysql-start[1747]: =================================================
Feb 13 22:30:03 DB_1 mysql-start[1747]: 2025-02-13 22:30:03 1 [Note] WSREP: wsrep_notify_cmd is not defined, skipping notification.
Feb 13 22:30:03 DB_1 mysql-start[1747]: 2025-02-13 22:30:03 1 [Note] WSREP: Draining apply monitors after IST up to 675185
Feb 13 22:30:03 DB_1 mysql-start[1747]: 2025-02-13 22:30:03 1 [Note] WSREP: IST received: ab262b68-e4b4-11ef-b301-2fd85ce810cd:675185
Feb 13 22:30:03 DB_1 mysql-start[1747]: 2025-02-13 22:30:03 1 [ERROR] WSREP: /build/source/gcs/src/gcs.cpp:s_join():970: Sending JOIN failed: -103 (Connection was closed).
Feb 13 22:30:03 DB_1 mysql-start[1747]: 2025-02-13 22:30:03 1 [Warning] WSREP: Failed to JOIN the cluster after SST gcs_join(ab262b68-e4b4-11ef-b301-2fd85ce810cd:675185) failed
Feb 13 22:30:03 DB_1 mysql-start[1747]:          at /build/source/galera/src/galera_gcs.hpp:join():220
Feb 13 22:30:03 DB_1 mysql-start[1747]: 2025-02-13 22:30:03 1 [Note] WSREP: Lowest cert index boundary for CC from sst: 675031
Feb 13 22:30:03 DB_1 mysql-start[1747]: 2025-02-13 22:30:03 1 [Note] WSREP: Min available from gcache for CC from sst: 618397
Feb 13 22:30:03 DB_1 mysql-start[1747]: 2025-02-13 22:30:03 0 [Note] WSREP: Unable to report last applied write-set to cluster. Will try later. (gcs_sm_enter(): 77 seqno: 675184)
Feb 13 22:30:03 DB_1 mysql-start[1747]: 2025-02-13 22:30:03 0 [Note] WSREP: Unable to report last applied write-set to cluster. Will try later. (gcs_sm_enter(): 77 seqno: 675195)
Feb 13 22:30:03 DB_1 mysql-start[1747]: 2025-02-13 22:30:03 1 [Note] WSREP: ================================================
Feb 13 22:30:03 DB_1 mysql-start[1747]: View:
Feb 13 22:30:03 DB_1 mysql-start[1747]:   id: ab262b68-e4b4-11ef-b301-2fd85ce810cd:675228
Feb 13 22:30:03 DB_1 mysql-start[1747]:   status: non-primary
Feb 13 22:30:03 DB_1 mysql-start[1747]:   protocol_version: 4
Feb 13 22:30:03 DB_1 mysql-start[1747]:   capabilities: MULTI-MASTER, CERTIFICATION, PARALLEL_APPLYING, REPLAY, ISOLATION, PAUSE, CAUSAL_READ, INCREMENTAL_WS, UNORDERED, PREORDERED, STREAMING, NBO
Feb 13 22:30:03 DB_1 mysql-start[1747]:   final: no
Feb 13 22:30:03 DB_1 mysql-start[1747]:   own_index: 0
Feb 13 22:30:03 DB_1 mysql-start[1747]:   members(1):
Feb 13 22:30:03 DB_1 mysql-start[1747]:         0: 93580ebb-ea51-11ef-9088-7f91c5179652, DB_1
Feb 13 22:30:03 DB_1 mysql-start[1747]: =================================================
Feb 13 22:30:03 DB_1 mysql-start[1747]: 2025-02-13 22:30:03 1 [Note] WSREP: Non-primary view
Feb 13 22:30:03 DB_1 mysql-start[1747]: 2025-02-13 22:30:03 1 [Note] WSREP: wsrep_notify_cmd is not defined, skipping notification.
Feb 13 22:30:03 DB_1 mysql-start[1747]: 2025-02-13 22:30:03 1 [Note] WSREP: ================================================
Feb 13 22:30:03 DB_1 mysql-start[1747]: View:
Feb 13 22:30:03 DB_1 mysql-start[1747]:   id: ab262b68-e4b4-11ef-b301-2fd85ce810cd:675228
Feb 13 22:30:03 DB_1 mysql-start[1747]:   status: non-primary
Feb 13 22:30:03 DB_1 mysql-start[1747]:   protocol_version: 4
Feb 13 22:30:03 DB_1 mysql-start[1747]:   capabilities: MULTI-MASTER, CERTIFICATION, PARALLEL_APPLYING, REPLAY, ISOLATION, PAUSE, CAUSAL_READ, INCREMENTAL_WS, UNORDERED, PREORDERED, STREAMING, NBO
Feb 13 22:30:03 DB_1 mysql-start[1747]:   final: yes
Feb 13 22:30:03 DB_1 mysql-start[1747]:   own_index: -1
Feb 13 22:30:03 DB_1 mysql-start[1747]:   members(0):
Feb 13 22:30:03 DB_1 mysql-start[1747]: =================================================
Feb 13 22:30:03 DB_1 mysql-start[1747]: 2025-02-13 22:30:03 1 [Note] WSREP: Non-primary view
Feb 13 22:30:03 DB_1 mysql-start[1747]: 2025-02-13 22:30:03 1 [Note] WSREP: Server status change disconnecting -> disconnected
Feb 13 22:30:03 DB_1 mysql-start[1747]: 2025-02-13 22:30:03 1 [Note] WSREP: wsrep_notify_cmd is not defined, skipping notification.
Feb 13 22:30:03 DB_1 mysql-start[1747]: 2025-02-13 22:30:03 1 [Note] WSREP: Applier thread exiting ret: 0 thd: 1
Feb 13 22:30:03 DB_1 mysql-start[1747]: 2025-02-13 22:30:03 1 [Warning] Aborted connection 1 to db: 'unconnected' user: 'unauthenticated' host: '' (This connection closed normally without authentication)
Feb 13 22:30:03 DB_1 mysql-start[1747]: 2025-02-13 22:30:03 2 [Note] WSREP: rollbacker thread exiting 2
Feb 13 22:30:03 DB_1 mysql-start[1747]: 2025-02-13 22:30:03 2 [Warning] Aborted connection 2 to db: 'unconnected' user: 'unauthenticated' host: '' (This connection closed normally without authentication)
Feb 13 22:30:03 DB_1 mysql-start[1747]: 2025-02-13 22:30:03 0 [Note] WSREP: dtor state: CLOSED
Feb 13 22:30:03 DB_1 mysql-start[1747]: 2025-02-13 22:30:03 0 [Note] WSREP: MemPool(TrxHandleSlave): hit ratio: 0, misses: 196, in use: 196, in pool: 0
Feb 13 22:30:03 DB_1 mysql-start[1747]: 2025-02-13 22:30:03 0 [Note] WSREP: mon: entered 187 oooe fraction 0 oool fraction 0
Feb 13 22:30:03 DB_1 mysql-start[1747]: 2025-02-13 22:30:03 0 [Note] WSREP: mon: entered 187 oooe fraction 0 oool fraction 0
Feb 13 22:30:03 DB_1 mysql-start[1747]: 2025-02-13 22:30:03 0 [Note] WSREP: mon: entered 46 oooe fraction 0 oool fraction 0.0217391
Feb 13 22:30:03 DB_1 mysql-start[1747]: 2025-02-13 22:30:03 0 [Note] WSREP: cert index usage at exit 7264
Feb 13 22:30:03 DB_1 mysql-start[1747]: 2025-02-13 22:30:03 0 [Note] WSREP: cert trx map usage at exit 196
Feb 13 22:30:03 DB_1 mysql-start[1747]: 2025-02-13 22:30:03 0 [Note] WSREP: deps set usage at exit 0
Feb 13 22:30:03 DB_1 mysql-start[1747]: 2025-02-13 22:30:03 0 [Note] WSREP: avg deps dist 22.0153
Feb 13 22:30:03 DB_1 mysql-start[1747]: 2025-02-13 22:30:03 0 [Note] WSREP: avg cert interval 526998
Feb 13 22:30:03 DB_1 mysql-start[1747]: 2025-02-13 22:30:03 0 [Note] WSREP: cert index size 7264
Feb 13 22:30:03 DB_1 mysql-start[1747]: 2025-02-13 22:30:03 0 [Note] WSREP: Service thread queue flushed.
Feb 13 22:30:03 DB_1 mysql-start[1747]: 2025-02-13 22:30:03 0 [Note] WSREP: wsdb trx map usage 0 conn query map usage 0
Feb 13 22:30:03 DB_1 mysql-start[1747]: 2025-02-13 22:30:03 0 [Note] WSREP: MemPool(LocalTrxHandle): hit ratio: 0, misses: 0, in use: 0, in pool: 0
Feb 13 22:30:03 DB_1 mysql-start[1747]: 2025-02-13 22:30:03 0 [Note] WSREP: Flushing memory map to disk...
Feb 13 22:30:03 DB_1 mysql-start[1747]: 2025-02-13 22:30:03 0 [Note] WSREP: Deinitializing event service v1
Feb 13 22:30:03 DB_1 mysql-start[1747]: 2025-02-13 22:30:03 0 [Note] WSREP: Deinitializing allowlist service v1
Feb 13 22:30:03 DB_1 mysql-start[1747]: 2025-02-13 22:30:03 0 [Note] InnoDB: FTS optimize thread exiting.
Feb 13 22:30:03 DB_1 mysql-start[1747]: 2025-02-13 22:30:03 0 [Note] InnoDB: Starting shutdown...
Feb 13 22:30:03 DB_1 mysql-start[1747]: 2025-02-13 22:30:03 0 [Note] InnoDB: Dumping buffer pool(s) to /var/lib/mysql/ib_buffer_pool
Feb 13 22:30:03 DB_1 mysql-start[1747]: 2025-02-13 22:30:03 0 [Note] InnoDB: Restricted to 12160 pages due to innodb_buf_pool_dump_pct=25
Feb 13 22:30:03 DB_1 mysql-start[1747]: 2025-02-13 22:30:03 0 [Note] InnoDB: Buffer pool(s) dump completed at 250213 22:30:03
Feb 13 22:30:04 DB_1 mysql-start[1747]: 2025-02-13 22:30:04 0 [Note] InnoDB: Removed temporary tablespace data file: "./ibtmp1"
Feb 13 22:30:04 DB_1 mysql-start[1747]: 2025-02-13 22:30:04 0 [Note] InnoDB: Shutdown completed; log sequence number 53505574459; transaction id 15551560
Feb 13 22:30:04 DB_1 mysql-start[1747]: 2025-02-13 22:30:04 0 [Note] /nix/store/ndjq0pz95wyrr5vjngk6mv6407gwylra-mariadb-server-11.4.5/bin/mysqld: Shutdown complete
Feb 13 22:30:04 DB_1 systemd[1]: mysql.service: Failed with result 'exit-code'.
Feb 13 22:30:04 DB_1 systemd[1]: Failed to start MySQL Server.
Feb 13 22:30:04 DB_1 systemd[1]: mysql.service: Consumed 5.149s CPU time, 499.1M memory peak, 195.2M read from disk, 21.3M written to disk, 1M incoming IP traffic, 116.5K outgoing IP traffic.
```
