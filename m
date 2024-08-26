From: "vgvassilev" <vgvassilev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: workaround upsteam issue 14778
Date: Mon, 26 Aug 2024 18:21:03 +0000
Message-ID: <292446.c2310800826@nixpkgs.nixlore.dev>
In-Reply-To: <292446@nixpkgs.nixlore.dev>
References: <292446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292446#issuecomment-2310800826
X-GitHub-Login: vgvassilev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> # nix build nixpkgs#root -o root_out
> # ldd root_out/lib/libCling.so                                                                                              % 
> 	linux-vdso.so.1 (0x00007ffdc6bea000)
> 	libdl.so.2 => /nix/store/5adwdl39g3k9a2j0qadvirnliv4r7pwd-glibc-2.39-52/lib/libdl.so.2 (0x00007eff4afcc000)
> 	librt.so.1 => /nix/store/5adwdl39g3k9a2j0qadvirnliv4r7pwd-glibc-2.39-52/lib/librt.so.1 (0x00007eff4afc7000)
> 	libz.so.1 => /nix/store/zm7nh67qxgyski4j23vyd993kbmw3248-zlib-1.3.1/lib/libz.so.1 (0x00007eff4afa9000)
> 	libncursesw.so.6 => /nix/store/i5afycwh0kw99g4ba0nqrwn9g8nfcf6l-ncurses-6.4.20221231/lib/libncursesw.so.6 (0x00007eff4af33000)
> 	libstdc++.so.6 => /nix/store/jfilhsiqdgm4nks2z6labx3iq9qd077a-gcc-13.3.0-lib/lib/libstdc++.so.6 (0x00007eff3fa00000)
> 	libm.so.6 => /nix/store/5adwdl39g3k9a2j0qadvirnliv4r7pwd-glibc-2.39-52/lib/libm.so.6 (0x00007eff3fd1a000)
> 	libgcc_s.so.1 => /nix/store/jfilhsiqdgm4nks2z6labx3iq9qd077a-gcc-13.3.0-lib/lib/libgcc_s.so.1 (0x00007eff4af0c000)
> 	libpthread.so.0 => /nix/store/5adwdl39g3k9a2j0qadvirnliv4r7pwd-glibc-2.39-52/lib/libpthread.so.0 (0x00007eff4af07000)
> 	libc.so.6 => /nix/store/5adwdl39g3k9a2j0qadvirnliv4r7pwd-glibc-2.39-52/lib/libc.so.6 (0x00007eff3f809000)
> 	/nix/store/dbcw19dshdwnxdv5q2g6wldj6syyvq7l-glibc-2.39-52/lib64/ld-linux-x86-64.so.2 (0x00007eff4afd3000)
> ```
> 
> I think ROOT insists on static linking, this is why there should be nothing from LLVM here.

Yes, but I do not understand how, if we are linking llvm statically, this clashes with Mesa. We do `dlopen(libCling, RTLD_LOCAL)`... Can you show a backtrace of the symbol clash?
