From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colorstorm: 2.0.0 -> 2.0.0-unstable-2025-01-17
Date: Mon, 27 Jan 2025 11:30:30 +0000
Message-ID: <377279.c2615507982@nixpkgs.nixlore.dev>
In-Reply-To: <377279@nixpkgs.nixlore.dev>
References: <377279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377279#issuecomment-2615507982
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit: fixed by `pkgs/by-name/co/colorstorm/0001-fix-segfault.patch` (this might cause a memory leak, but should be fine as `colorstorm` isn't a long running application, and it appears the same potential leak was already part of 2.0.0, at least this fixes the segfault until upstream comes up with something better)

Upstream PR: https://github.com/benbusby/colorstorm/pull/17

---

Tested running on https://github.com/benbusby/colorstorm/blob/main/examples/earthbound-themes.json as `colorstorm earthbound-themes.json`. Unfortunately, it looks like the changes from https://github.com/benbusby/colorstorm/pull/15 weren't thoroughly tested.

## Before this PR:

### `aarch64-darwin`

  Zig 0.9 build failure
> -- Installing: /nix/store/d1xamfvzwgpikfgd9xam14vhfm54543p-zig-0.9.1/lib
       > thread 802309 panic: Darwin is handled separately via std.zig.system.darwin module
       > Unable to dump stack trace: debug info stripped
       > ::
       > :: ERROR: Subprocess aborted
       > :: (execute_process)
       > ::
       > :: argv: /tmp/nix-build-zig-0.9.1.drv-0/source/build/zig build --zig-lib-dir /tmp/nix-build-zig-0.9.1.drv-0/source/lib -Dlib-files-only --prefix /nix/store/d1xamfvzwgpikfgd9xam14vhfm54543p-zig-0.9.1 -Dconfig_h=/tmp/nix-build-zig-0.9.1.drv-0/source/build/config.h install
       > ::
       > :: argv[0]: /tmp/nix-build-zig-0.9.1.drv-0/source/build/zig
       > :: argv[1]: build
       > :: argv[2]: --zig-lib-dir
       > :: argv[3]: /tmp/nix-build-zig-0.9.1.drv-0/source/lib
       > :: argv[4]: -Dlib-files-only
       > :: argv[5]: --prefix
       > :: argv[6]: /nix/store/d1xamfvzwgpikfgd9xam14vhfm54543p-zig-0.9.1
       > :: argv[7]: -Dconfig_h=/tmp/nix-build-zig-0.9.1.drv-0/source/build/config.h
       > :: argv[8]: install
       > ::
       > CMake Error at /tmp/nix-build-zig-0.9.1.drv-0/source/cmake/install.cmake:36 (message):
       > Call Stack (most recent call first):
       >   cmake_install.cmake:67 (include)
       >
       >
       > make: *** [Makefile:100: install] Fehler 1

### `x86_64-linux`

  Build and execution successful
```
-- vim
   ./colorstorm-out/vim/colors/earthbound.vim
   ./colorstorm-out/vim/colors/moonside.vim
   ./colorstorm-out/vim/colors/threed.vim
   ./colorstorm-out/vim/colors/fire-spring.vim
   ./colorstorm-out/vim/colors/dusty-dunes.vim
   ./colorstorm-out/vim/colors/magicant.vim
   ./colorstorm-out/vim/colors/cave-of-the-past.vim
   ./colorstorm-out/vim/colors/devils-machine.vim
-- vscode
   ./colorstorm-out/vscode/themes/earthbound.json
   ./colorstorm-out/vscode/themes/moonside.json
   ./colorstorm-out/vscode/themes/threed.json
   ./colorstorm-out/vscode/themes/fire-spring.json
   ./colorstorm-out/vscode/themes/dusty-dunes.json
   ./colorstorm-out/vscode/themes/magicant.json
   ./colorstorm-out/vscode/themes/cave-of-the-past.json
   ./colorstorm-out/vscode/themes/devils-machine.json
-- sublime
   ./colorstorm-out/sublime/earthbound.tmTheme
   ./colorstorm-out/sublime/moonside.tmTheme
   ./colorstorm-out/sublime/threed.tmTheme
   ./colorstorm-out/sublime/fire-spring.tmTheme
   ./colorstorm-out/sublime/dusty-dunes.tmTheme
   ./colorstorm-out/sublime/magicant.tmTheme
   ./colorstorm-out/sublime/cave-of-the-past.tmTheme
   ./colorstorm-out/sublime/devils-machine.tmTheme
-- atom
   ./colorstorm-out/atom/themes/earthbound-syntax/colors.less
   ./colorstorm-out/atom/themes/moonside-syntax/colors.less
   ./colorstorm-out/atom/themes/threed-syntax/colors.less
   ./colorstorm-out/atom/themes/fire-spring-syntax/colors.less
   ./colorstorm-out/atom/themes/dusty-dunes-syntax/colors.less
   ./colorstorm-out/atom/themes/magicant-syntax/colors.less
   ./colorstorm-out/atom/themes/cave-of-the-past-syntax/colors.less
   ./colorstorm-out/atom/themes/devils-machine-syntax/colors.less
-- iterm2
   ./colorstorm-out/iterm2/earthbound.itermcolors
   ./colorstorm-out/iterm2/moonside.itermcolors
   ./colorstorm-out/iterm2/threed.itermcolors
   ./colorstorm-out/iterm2/fire-spring.itermcolors
   ./colorstorm-out/iterm2/dusty-dunes.itermcolors
   ./colorstorm-out/iterm2/magicant.itermcolors
   ./colorstorm-out/iterm2/cave-of-the-past.itermcolors
   ./colorstorm-out/iterm2/devils-machine.itermcolors
```
## After this PR:

### `aarch64-darwin`

  Execution fails with segmentation fault
```
-- vim
Segmentation fault at address 0x100af8010
Panicked during a panic. Aborting.
Abort trap: 6
```
### `x86_64-linux`

  Execution fails with segmentation fault
```
-- vim
Segmentation fault at address 0x7f71652ac010
???:?:?: 0x101d94a in ??? (exe)
Unwind information for `exe:0x101d94a` was not available, trace may be incomplete

[1]    1674128 abort (core dumped)
```
