From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Thu, 27 Jun 2024 19:19:35 +0000
Message-ID: <272380.c2195503526@nixpkgs.nixlore.dev>
In-Reply-To: <272380@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#issuecomment-2195503526
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update script doesn't work for me if `tmpfs` isn't mounted to `/tmp`:

**Without mount**
```sh
$ ./result
/tmp/tmp.EuM1YZ1Blz ~/nixpkgs
# Keys stuff ...
Mode: STANDALONE_ONCE
Jail parameters: hostname:'NSJAIL', chroot:'/', process:'/nix/store/vw3v4mjqfgda7sfkvmgapa6gyba71kvq-gradle-commands.sh', bind:[::]:0, max_conns:0, max_conns_per_ip:0, time_limit:0, personality:0, daemonize:false, clone_newnet:false, clone_newuser:true, clone_newns:true, clone_newpid:true, clone_newipc:true, clone_newuts:true, clone_newcgroup:true, clone_newtime:false, keep_caps:true, disable_no_new_privs:false, max_cpus:0
Mount: '/' -> '/' flags:MS_RDONLY|MS_BIND|MS_REC|MS_PRIVATE type:'' options:'' dir:true
Mount: '/home' flags: type:'tmpfs' options:'size=4194304' dir:true
Mount: '/root' flags: type:'tmpfs' options:'size=4194304' dir:true
Mount: '/nix/store/srkic5rxmd2n3l9wkdk36n99f6fr0ha2-nixpkgs' -> '/nix/store/srkic5rxmd2n3l9wkdk36n99f6fr0ha2-nixpkgs' flags:MS_RDONLY|MS_BIND|MS_REC|MS_PRIVATE type:'' options:'' dir:true
Mount: '/proc' flags:MS_RDONLY type:'proc' options:'' dir:true
Uid map: inside_uid:1000 outside_uid:1000 count:1 newuidmap:false
Gid map: inside_gid:100 outside_gid:100 count:1 newgidmap:false
Executing '/nix/store/vw3v4mjqfgda7sfkvmgapa6gyba71kvq-gradle-commands.sh' for '[STANDALONE MODE]'
error: creating directory '/tmp/nix-shell-1-1': Read-only file system
pid=257070 ([STANDALONE MODE]) exited with status: 1, (PIDs left: 0)
```
**With mount**
```sh
$ sudo mount -t tmpfs tmpfs /tmp
$ ./result
/tmp/tmp.EuM1YZ1Blz ~/nixpkgs
# Keys stuff ...
Mode: STANDALONE_ONCE
Jail parameters: hostname:'NSJAIL', chroot:'/', process:'/nix/store/vw3v4mjqfgda7sfkvmgapa6gyba71kvq-gradle-commands.sh', bind:[::]:0, max_conns:0, max_conns_per_ip:0, time_limit:0, personality:0, daemonize:false, clone_newnet:false, clone_newuser:true, clone_newns:true, clone_newpid:true, clone_newipc:true, clone_newuts:true, clone_newcgroup:true, clone_newtime:false, keep_caps:true, disable_no_new_privs:false, max_cpus:0
Mount: '/' -> '/' flags:MS_RDONLY|MS_BIND|MS_REC|MS_PRIVATE type:'' options:'' dir:true
Mount: '/home' flags: type:'tmpfs' options:'size=4194304' dir:true
Mount: '/root' flags: type:'tmpfs' options:'size=4194304' dir:true
Mount: '/nix/store/srkic5rxmd2n3l9wkdk36n99f6fr0ha2-nixpkgs' -> '/nix/store/srkic5rxmd2n3l9wkdk36n99f6fr0ha2-nixpkgs' flags:MS_RDONLY|MS_BIND|MS_REC|MS_PRIVATE type:'' options:'' dir:true
Mount: '/proc' flags:MS_RDONLY type:'proc' options:'' dir:true
Uid map: inside_uid:1000 outside_uid:1000 count:1 newuidmap:false
Gid map: inside_gid:100 outside_gid:100 count:1 newgidmap:false
Executing '/nix/store/vw3v4mjqfgda7sfkvmgapa6gyba71kvq-gradle-commands.sh' for '[STANDALONE MODE]'

Welcome to Gradle 8.8!
# ...
BUILD SUCCESSFUL in 4m 48s
5 actionable tasks: 5 executed
pid=260183 ([STANDALONE MODE]) exited with status: 0, (PIDs left: 0)
```
Does this have something to do with `/home` and `/root` being mounted with `type:'tmpfs'` in nsjail, perhaps?
