From: "BeiNacht" <BeiNacht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xone: added fix for kernel version 6.12
Date: Wed, 09 Oct 2024 12:31:52 +0000
Message-ID: <347471.c2402194107@nixpkgs.nixlore.dev>
In-Reply-To: <347471@nixpkgs.nixlore.dev>
References: <347471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347471#issuecomment-2402194107
X-GitHub-Login: BeiNacht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should i also open an issue for this patch? But when you are using linuxPackages_testing. Xone is not building.

```error: builder for '/nix/store/bifx0a9m19zsxrb5bj8yv5mfflnf6jla-xone-0.3-unstable-2024-03-16.drv' failed with exit code 2;
       last 25 log lines:
       >   CC [M]  /build/source/auth/crypto.o
       >   CC [M]  /build/source/driver/common.o
       >   LD [M]  /build/source/xone-gip.o
       >   CC [M]  /build/source/driver/gamepad.o
       >   LD [M]  /build/source/xone-gip-gamepad.o
       >   CC [M]  /build/source/driver/headset.o
       > /build/source/driver/headset.c: In function 'gip_headset_pcm_hw_params':
       > /build/source/driver/headset.c:93:16: error: implicit declaration of function 'snd_pcm_lib_alloc_vmalloc_buffer' [-Werror=implicit-function-declaration]
       >    93 |         return snd_pcm_lib_alloc_vmalloc_buffer(sub,
       >       |                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > /build/source/driver/headset.c: In function 'gip_headset_pcm_hw_free':
       > /build/source/driver/headset.c:99:16: error: implicit declaration of function 'snd_pcm_lib_free_vmalloc_buffer'; did you mean 'snd_pcm_lib_malloc_pages'? [-Werror=implicit-function-declaration]
       >    99 |         return snd_pcm_lib_free_vmalloc_buffer(sub);
       >       |                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       >       |                snd_pcm_lib_malloc_pages
       > /build/source/driver/headset.c: At top level:
       > /build/source/driver/headset.c:160:17: error: 'snd_pcm_lib_get_vmalloc_page' undeclared here (not in a function); did you mean 'snd_pcm_lib_malloc_pages'?
       >   160 |         .page = snd_pcm_lib_get_vmalloc_page,
       >       |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
       >       |                 snd_pcm_lib_malloc_pages
       > cc1: some warnings being treated as errors
       > make[2]: *** [/nix/store/x2dfzvn5skf5d4yphlbzvravzg6r53ly-linux-6.12-rc1-dev/lib/modules/6.12.0-rc1/source/scripts/Makefile.build:229: /build/source/driver/headset.o] Error 1
       > make[1]: *** [/nix/store/x2dfzvn5skf5d4yphlbzvravzg6r53ly-linux-6.12-rc1-dev/lib/modules/6.12.0-rc1/source/Makefile:1936: /build/source] Error 2
       > make: *** [/nix/store/x2dfzvn5skf5d4yphlbzvravzg6r53ly-linux-6.12-rc1-dev/lib/modules/6.12.0-rc1/source/Makefile:224: __sub-make] Error 2
       > make: Leaving directory '/nix/store/x2dfzvn5skf5d4yphlbzvravzg6r53ly-linux-6.12-rc1-dev/lib/modules/6.12.0-rc1/build'
       For full logs, run 'nix log /nix/store/bifx0a9m19zsxrb5bj8yv5mfflnf6jla-xone-0.3-unstable-2024-03-16.drv'.
error: 1 dependencies of derivation '/nix/store/qfy59p4ip2pck93pk9p931jr7wx11slz-linux-6.12-rc1-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hb46z8360abay781axpwzy47w388mbna-nixos-system-desktop-24.11.20241006.c31898a.drv' failed to build
```
