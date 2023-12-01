From: "Hubro" <Hubro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: bob (neovim)
Date: Fri, 01 Dec 2023 20:55:20 +0000
Message-ID: <271480.c1836764058@nixpkgs.nixlore.dev>
In-Reply-To: <271480@nixpkgs.nixlore.dev>
References: <271480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271480#issuecomment-1836764058
X-GitHub-Login: Hubro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Neovim provides a flake, why don't just `nix run 'github:neovim/neovim/v0.8.2?dir=contrib'`?
>
> You can replace `v0.8.2` with any tag/branch/commit you want

That blew my mind a little, I didn't know I could `nix run` with a github URL, but after some quick tests it's not working so great:
```
$ nix run 'github:neovim/neovim/v0.9.2?dir=contrib' -- --version
error: builder for '/nix/store/qfab9m397sb7ba0sps46n3ny46gdl39h-neovim-unwrapped-fe869a8.drv' failed with exit code 2;
       last 10 log lines:
       > [ 92%] Building C object src/nvim/CMakeFiles/nvim.dir/__/xdiff/xpatience.c.o
       > [ 92%] Building C object src/nvim/CMakeFiles/nvim.dir/__/xdiff/xprepare.c.o
       > [ 92%] Building C object src/nvim/CMakeFiles/nvim.dir/__/xdiff/xutils.c.o
       > [ 92%] Linking C executable ../../bin/nvim
       > /nix/store/frh9l9nrdysasdi2gs7i241s241ngjw2-binutils-2.39/bin/ld: /build/ccd63hmI.ltrans32.ltrans.o: in function `tree_get_ranges':
       > <artificial>:(.text+0xd23): undefined reference to `ts_tree_included_ranges'
       > collect2: error: ld returned 1 exit status
       > make[2]: *** [src/nvim/CMakeFiles/nvim.dir/build.make:4641: bin/nvim] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:529: src/nvim/CMakeFiles/nvim.dir/all] Error 2
       > make: *** [Makefile:156: all] Error 2
       For full logs, run 'nix log /nix/store/qfab9m397sb7ba0sps46n3ny46gdl39h-neovim-unwrapped-fe869a8.drv'.
```
```
$ nix run 'github:neovim/neovim/v0.9.4?dir=contrib' -- --version
error: builder for '/nix/store/9mhkz4vp7cs2sbn2w88p2gbifrscsihh-neovim-unwrapped-d772f69.drv' failed with exit code 2;
       last 10 log lines:
       > [ 92%] Building C object src/nvim/CMakeFiles/nvim.dir/__/xdiff/xpatience.c.o
       > [ 92%] Building C object src/nvim/CMakeFiles/nvim.dir/__/xdiff/xprepare.c.o
       > [ 92%] Building C object src/nvim/CMakeFiles/nvim.dir/__/xdiff/xutils.c.o
       > [ 92%] Linking C executable ../../bin/nvim
       > /nix/store/frh9l9nrdysasdi2gs7i241s241ngjw2-binutils-2.39/bin/ld: /build/ccG6zRz0.ltrans32.ltrans.o: in function `tree_get_ranges':
       > <artificial>:(.text+0xd23): undefined reference to `ts_tree_included_ranges'
       > collect2: error: ld returned 1 exit status
       > make[2]: *** [src/nvim/CMakeFiles/nvim.dir/build.make:4641: bin/nvim] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:529: src/nvim/CMakeFiles/nvim.dir/all] Error 2
       > make: *** [Makefile:156: all] Error 2
       For full logs, run 'nix log /nix/store/9mhkz4vp7cs2sbn2w88p2gbifrscsihh-neovim-unwrapped-d772f69.drv'.
```
```
$ nix run 'github:neovim/neovim/983defd284f5941c870d7868cdb60587a98ab348?dir=contrib' -- --version
error: builder for '/nix/store/rps871j075kz4pxnnhikg8hp9zpl616b-neovim-unwrapped-983defd.drv' failed with exit code 1;
       last 10 log lines:
       >   /nix/store/wcsjjx87b60j7fcm12vvl8qhvyr7ajjg-libvterm-neovim-0.3.2/include)
       > Call Stack (most recent call first):
       >   /nix/store/bnmxyb30n6b5fq1gj3f4jzwxf7z8b4ls-cmake-3.25.3/share/cmake-3.25/Modules/FindPackageHandleStandardArgs.cmake:598 (_FPHSA_FAILURE_MESSAGE)
       >   cmake/FindLibvterm.cmake:23 (find_package_handle_standard_args)
       >   src/nvim/CMakeLists.txt:40 (find_package)
       >
       >
       > -- Configuring incomplete, errors occurred!
       > See also "/build/nk5zrz4ci6zfpkf049lwd4c5nx3lwm72-source/build/CMakeFiles/CMakeOutput.log".
       > See also "/build/nk5zrz4ci6zfpkf049lwd4c5nx3lwm72-source/build/CMakeFiles/CMakeError.log".
       For full logs, run 'nix log /nix/store/rps871j075kz4pxnnhikg8hp9zpl616b-neovim-unwrapped-983defd.drv'.
```
The entire point of Nix and flakes is perfectly reproducible builds, so I'm guessing the flake is broken?
