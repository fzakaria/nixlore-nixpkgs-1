From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [24.11] rspamd: 3.10.2 -> 3.11.1
Date: Mon, 21 Apr 2025 21:10:02 +0000
Message-ID: <395187.c2819511594@nixpkgs.nixlore.dev>
In-Reply-To: <395187@nixpkgs.nixlore.dev>
References: <395187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395187#issuecomment-2819511594
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note I had to rollback to rspamd `3.10.2` on my 24.11 mail server because of:
```
Apr 21 22:15:45 systemd[1]: Started Rspamd Service.
Apr 21 22:15:45 rspamd[22427]: 2025-04-21 22:15:45 #22427(main) <458ba0>; main; main: rspamd 3.11.1 is loading configuration, build id: release
Apr 21 22:15:45 rspamd[22427]: <>; lua; lua_cfg_transform.lua:454: converted surbl rules to rbl rules
Apr 21 22:15:45 rspamd[22427]: <>; lua; lua_cfg_transform.lua:468: converted emails rules to rbl rules
Apr 21 22:15:45 rspamd[22427]: <fr4w3s>; cfg; rspamd_config_set_action_score: action reject has been already registered with priority 0, override it with new priority: 0, old threshold: nan, new threshold: 15.00
Apr 21 22:15:45 rspamd[22427]: <fr4w3s>; cfg; rspamd_config_set_action_score: action add header has been already registered with priority 0, override it with new priority: 0, old threshold: nan, new threshold: 6.00
Apr 21 22:15:45 rspamd[22427]: <fr4w3s>; cfg; rspamd_config_set_action_score: action greylist has been already registered with priority 0, override it with new priority: 0, old threshold: nan, new threshold: 4.00
Apr 21 22:15:45 rspamd[22427]: <fr4w3s>; cfg; rspamd_rcl_worker_handler: unknown worker attribute: type; worker type: controller
Apr 21 22:15:45 rspamd[22427]: <fr4w3s>; cfg; rspamd_rcl_worker_handler: unknown worker attribute: type; worker type: rspamd_proxy
Apr 21 22:15:45 rspamd[22427]: <>; ; rspamd_regexp_library_init: pcre is compiled with JIT for x86 64bit (little endian + unaligned)
Apr 21 22:15:45 rspamd[22427]: <fr4w3s>; cfg; rspamd_map_parse_backend: map '/etc/rspamd/local.d/maps.d/exe_clickbait.inc' is not found, but it can be loaded automatically later
Apr 21 22:15:45 rspamd[22427]: <fr4w3s>; lua; lua_redis.lua:605: use default Redis settings for neural
Apr 21 22:15:45 rspamd[22427]: <fr4w3s>; lua; init.lua:59: controller plugin maps; register webui path query_specific
Apr 21 22:15:45 rspamd[22427]: <fr4w3s>; lua; init.lua:59: controller plugin maps; register webui path list
Apr 21 22:15:45 rspamd[22427]: <fr4w3s>; lua; init.lua:59: controller plugin maps; register webui path query
Apr 21 22:15:45 rspamd[22427]: <fr4w3s>; lua; init.lua:59: controller plugin maps; register webui path query_json
Apr 21 22:15:45 rspamd[22427]: <fr4w3s>; lua; init.lua:59: controller plugin fuzzy; register webui path hashes
Apr 21 22:15:45 rspamd[22427]: <fr4w3s>; lua; init.lua:59: controller plugin neural; register webui path learn
Apr 21 22:15:45 rspamd[22427]: <fr4w3s>; lua; init.lua:59: controller plugin selectors; register webui path list_transforms
Apr 21 22:15:45 rspamd[22427]: <fr4w3s>; lua; init.lua:59: controller plugin selectors; register webui path check_selector
Apr 21 22:15:45 rspamd[22427]: <fr4w3s>; lua; init.lua:59: controller plugin selectors; register webui path list_extractors
Apr 21 22:15:45 rspamd[22427]: <fr4w3s>; lua; init.lua:59: controller plugin selectors; register webui path check_message
Apr 21 22:15:46 rspamd[22427]: <hsxxxx>; hyperscan; rspamd_hyperscan_maybe_load: error when trying to load cached hyperscan: cannot load hyperscan database from /var/lib/rspamd/d3f9db66c8e32a23b49d42439431d23d85416539925ee62a06a9fd641892a112.hsmp.unser: invalid version: 84148736 (84151040 expected)
Apr 21 22:15:46 rspamd[22427]: Stack trace (most recent call last):
Apr 21 22:15:46 rspamd[22427]: #11   Object "[0xffffffffffffffff]", at 0xffffffffffffffff, in
Apr 21 22:15:46 rspamd[22427]: #10   Object "/nix/store/iv5np45fx82kk73cz79v6zsq9kvs1vn5-rspamd-3.11.1/bin/rspamd", at 0x56109c5ba984, in
Apr 21 22:15:46 rspamd[22427]: #9    Object "/nix/store/maxa3xhmxggrc5v2vc0c3pjb79hjlkp9-glibc-2.40-66/lib/libc.so.6", at 0x7f5922032338, in __libc_start_main
Apr 21 22:15:46 rspamd[22427]: #8    Object "/nix/store/maxa3xhmxggrc5v2vc0c3pjb79hjlkp9-glibc-2.40-66/lib/libc.so.6", at 0x7f592203227d, in
Apr 21 22:15:46 rspamd[22427]: #7    Object "/nix/store/iv5np45fx82kk73cz79v6zsq9kvs1vn5-rspamd-3.11.1/bin/rspamd", at 0x56109c5b9c45, in
Apr 21 22:15:46 rspamd[22427]: #6    Object "/nix/store/iv5np45fx82kk73cz79v6zsq9kvs1vn5-rspamd-3.11.1/bin/rspamd", at 0x56109c5d2ea0, in
Apr 21 22:15:46 rspamd[22427]: #5    Object "/nix/store/iv5np45fx82kk73cz79v6zsq9kvs1vn5-rspamd-3.11.1/lib/rspamd/librspamd-server.so", at 0x7f59263640eb, in rspamd_config_read
Apr 21 22:15:46 rspamd[22427]: #4    Object "/nix/store/iv5np45fx82kk73cz79v6zsq9kvs1vn5-rspamd-3.11.1/lib/rspamd/librspamd-server.so", at 0x7f5926483ab4, in rspamd_language_detector_init
Apr 21 22:15:46 rspamd[22427]: #3    Object "/nix/store/iv5np45fx82kk73cz79v6zsq9kvs1vn5-rspamd-3.11.1/lib/rspamd/librspamd-server.so", at 0x7f5926319eaf, in rspamd_multipattern_compile
Apr 21 22:15:46 rspamd[22427]: #2    Object "/nix/store/k41iz0v29v63kvpyqd4whm21i2jmfjdc-vectorscan-5.4.11/lib/libhs.so.5", at 0x7f592265949b, in hs_compile_multi
Apr 21 22:15:46 rspamd[22427]: #1    Object "/nix/store/k41iz0v29v63kvpyqd4whm21i2jmfjdc-vectorscan-5.4.11/lib/libhs.so.5", at 0x7f5922657ec8, in
Apr 21 22:15:46 rspamd[22427]: #0    Object "/nix/store/k41iz0v29v63kvpyqd4whm21i2jmfjdc-vectorscan-5.4.11/lib/libhs.so.5", at 0x7f5922657b20, in
Apr 21 22:15:46 rspamd[22427]: Illegal instruction (Illegal operand [0x7f5922657b20])
```
