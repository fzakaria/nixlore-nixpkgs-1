From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omada-software-controller: init at 6.3.0.45
Date: Tue, 11 Feb 2025 18:10:38 +0000
Message-ID: <345652.c2651629535@nixpkgs.nixlore.dev>
In-Reply-To: <345652@nixpkgs.nixlore.dev>
References: <345652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345652#issuecomment-2651629535
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pathob is this working for you? I'm getting following coredumps:

coredump
```
           PID: 79552 (mongod)
           UID: 992 (omada)
           GID: 986 (omada)
        Signal: 4 (ILL)
     Timestamp: Tue 2025-02-11 19:09:56 CET (10s ago)
  Command Line: /nix/store/v2zvqj7i69wl2b45alpbx80g9az6x82q-omada-software-controller-5.15.8.2/bin/mongod --port 27217 --dbpath ../data/db -pidfilepath ../dat>
    Executable: /nix/store/bqpyhxigcdv0v2bdvqxdxsq15m157c72-mongodb-ce-7.0.16/bin/mongod
 Control Group: /system.slice/omada.service
          Unit: omada.service
         Slice: system.slice
       Boot ID: eacd8c545d524bd2a44817d36499b0cc
    Machine ID: 36bf4a15d74c4a6595af7a2c3960ee05
      Hostname: etra
       Storage: /var/lib/systemd/coredump/core.mongod.992.eacd8c545d524bd2a44817d36499b0cc.79552.1739297396000000.zst (present)
  Size on Disk: 46.8M
       Message: Process 79552 (mongod) of user 992 dumped core.
                
                Module libbrotlicommon.so.1 without build-id.
                Module libkeyutils.so.1 without build-id.
                Module libkrb5support.so.0 without build-id.
                Module libcom_err.so.3 without build-id.
                Module libk5crypto.so.3 without build-id.
                Module libkrb5.so.3 without build-id.
                Module libunistring.so.5 without build-id.
                Module libz.so.1 without build-id.
                Module libbrotlidec.so.1 without build-id.
                Module libzstd.so.1 without build-id.
                Module libgssapi_krb5.so.2 without build-id.
                Module libpsl.so.5 without build-id.
                Module libssh2.so.1 without build-id.
                Module libidn2.so.0 without build-id.
                Module libnghttp2.so.14 without build-id.
                Module libgcc_s.so.1 without build-id.
                Stack trace of thread 79552:
                #0  0x0000559e0e5af66c _ZN8tcmalloc7SizeMap4InitEv (/nix/store/bqpyhxigcdv0v2bdvqxdxsq15m157c72-mongodb-ce-7.0.16/bin/mongod + 0x7be966c)
                #1  0x0000559e0e5b8413 _ZN8tcmalloc6Static14InitStaticVarsEv (/nix/store/bqpyhxigcdv0v2bdvqxdxsq15m157c72-mongodb-ce-7.0.16/bin/mongod + 0x7bf>
                #2  0x0000559e0e5b9f7c _ZN8tcmalloc11ThreadCache10InitModuleEv (/nix/store/bqpyhxigcdv0v2bdvqxdxsq15m157c72-mongodb-ce-7.0.16/bin/mongod + 0x7>
                #3  0x0000559e0e5ba215 _ZN8tcmalloc11ThreadCache22CreateCacheIfNecessaryEv (/nix/store/bqpyhxigcdv0v2bdvqxdxsq15m157c72-mongodb-ce-7.0.16/bin/>
                #4  0x0000559e0e675fcd _ZN8tcmalloc27allocate_full_cpp_throw_oomEm (/nix/store/bqpyhxigcdv0v2bdvqxdxsq15m157c72-mongodb-ce-7.0.16/bin/mongod +>
                #5  0x0000559e0a4a876a _Z41__static_initialization_and_destruction_0ii.constprop.0 (/nix/store/bqpyhxigcdv0v2bdvqxdxsq15m157c72-mongodb-ce-7.0>
                #6  0x00007fc3895d032e __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a32e)
                #7  0x0000559e0a48d2a5 _start (/nix/store/bqpyhxigcdv0v2bdvqxdxsq15m157c72-mongodb-ce-7.0.16/bin/mongod + 0x3ac72a5)
                ELF object binary architecture: AMD x86-64
```
