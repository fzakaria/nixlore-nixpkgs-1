From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] steam: decimate
Date: Fri, 20 Sep 2024 05:16:53 +0000
Message-ID: <341219.c2362844220@nixpkgs.nixlore.dev>
In-Reply-To: <341219@nixpkgs.nixlore.dev>
References: <341219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341219#issuecomment-2362844220
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

will attempt, currently learning some gdb in hopes of getting a better clue of what is happening.

----

```
fabian@nixos ~/D/O/n/main (main)> gdb -q --args /nix/store/qn958zb91mvdhxinpwg2j90kc85xvrj6-bash-5.2p32/bin/bash /run/current-system/sw/bin/steam
Reading symbols from /nix/store/qn958zb91mvdhxinpwg2j90kc85xvrj6-bash-5.2p32/bin/bash...
(No debugging symbols found in /nix/store/qn958zb91mvdhxinpwg2j90kc85xvrj6-bash-5.2p32/bin/bash)
(gdb) catch exec
Catchpoint 1 (exec)
(gdb) run
Starting program: /nix/store/qn958zb91mvdhxinpwg2j90kc85xvrj6-bash-5.2p32/bin/bash /run/current-system/sw/bin/steam
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/vsghkzdz0yrmpz7m4dg2xw73vkl2l6m2-glibc-2.39-52/lib/libthread_db.so.1".
[Detaching after fork from child process 337343]
[Detaching after fork from child process 337344]
[Detaching after fork from child process 337345]
[Detaching after fork from child process 337346]
[Detaching after fork from child process 337347]
[Detaching after fork from child process 337348]
process 337330 is executing new program: /nix/store/xnw7asxni3093d1m061amzxjikyskrc8-bubblewrap-0.10.0/bin/bwrap

Catchpoint 1 (exec'd /nix/store/xnw7asxni3093d1m061amzxjikyskrc8-bubblewrap-0.10.0/bin/bwrap), 0x00007ffff7fe4580 in _start ()
   from /nix/store/vsghkzdz0yrmpz7m4dg2xw73vkl2l6m2-glibc-2.39-52/lib/ld-linux-x86-64.so.2
```

----

well didn't help much :|

```
(gdb) core-file /tmp/dumps/assert_20240919231739_8.dmp
"/tmp/dumps/assert_20240919231739_8.dmp" is not a core dump: file format not recognized
```
