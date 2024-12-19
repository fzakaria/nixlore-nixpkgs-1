From: "JonnieCache" <JonnieCache@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hyprlandPlugins.hypr-dynamic-cursors
Date: Thu, 19 Dec 2024 11:46:12 +0000
Message-ID: <366182.c2553507698@nixpkgs.nixlore.dev>
In-Reply-To: <366182@nixpkgs.nixlore.dev>
References: <366182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366182#issuecomment-2553507698
X-GitHub-Login: JonnieCache
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also seeing the same error trying to build the hyprexpo plugin. the problem appears to be in the hyprlang config parser. (on nixos-unstable)
```
error: builder for '/nix/store/g1agrn4z8yqyqncr0z51plsv0rxxylfn-hyprexpo-0.45.0.drv' failed with exit code 2;
       last 25 log lines:
       > Running phase: buildPhase
       > build flags: -j16 SHELL=/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash
       > [ 75%] Building CXX object CMakeFiles/hyprexpo.dir/main.cpp.
o
       > [ 75%] Building CXX object CMakeFiles/hyprexpo.dir/overview.cpp.o
       > [ 75%] Building CXX object CMakeFiles/hyprexpo.dir/CMakeFiles/3.30.5/CompilerIdCXX/CMakeCXXCompilerId.cpp.o
       > In file included from /nix/store/a9pkffqx2hp3falyz61g82vfnjd8z29a-hyprland-0.45.2-dev/include/hyprland/src/plugins/PluginAPI.hpp:32,
       >                  from /build/hyprexpo/globals.hpp:3,
       >                  from /build/hyprexpo/overview.hpp:5,
       >                  from /build/hyprexpo/overview.cpp:1:
       > /nix/store/3k3jkg26hd7nzisrhjb6xdczs8hg6ap8-hyprlang-0.6.0-dev/include/hyprlang.hpp:11:10: fatal error: print: No such file or directory
       >    11 | #include <print>
       >       |          ^~~~~~~
       > compilation terminated.
       > make[2]: *** [CMakeFiles/hyprexpo.dir/build.make:104: CMakeFiles/hyprexpo.dir/overview.cpp.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > In file included from /nix/store/a9pkffqx2hp3falyz61g82vfnjd8z29a-hyprland-0.45.2-dev/include/hyprland/src/config/ConfigManager.hpp:26,
       >                  from /nix/store/a9pkffqx2hp3falyz61g82vfnjd8z29a-hyprland-0.45.2-dev/include/hyprland/src/Compositor.hpp:11,
       >                  from /build/hyprexpo/main.cpp:5:
       > /nix/store/3k3jkg26hd7nzisrhjb6xdczs8hg6ap8-hyprlang-0.6.0-dev/include/hyprlang.hpp:11:10: fatal error: print: No such file or directory
       >    11 | #include <print>
       >       |          ^~~~~~~
       > compilation terminated.
       > make[2]: *** [CMakeFiles/hyprexpo.dir/build.make:90: CMakeFiles/hyprexpo.dir/main.cpp.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:83: CMakeFiles/hyprexpo.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
       For full logs, run 'nix log /nix/store/g1agrn4z8yqyqncr0z51plsv0rxxylfn-hyprexpo-0.45.0.drv'.
error: 1 dependencies of derivation '/nix/store/w20pcxnpnmm4yjdsz98w6r3irvydmar9-hm_hyprhyprland.conf.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gjjv5qsjim4gbg5npv3i9n93593a20ah-activation-script.drv' failed to build
error: 1 dependencies of derivation '/nix/store/j616g8b6d4nk8ky461yl4l6x1sf5flr2-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/y79fx12grngqp5dii3k57xv9rplr0qnj-unit-home-manager-XXXX.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/aqgmclmrs5xjwrplgp4h7l3ppsrpmklg-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ha82v4gl9lz3fwb34si77sb8dbm45hfg-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/daj7q4sbi418k94j80fqf14j238f6cbm-nixos-system-XXXX-25.05.20241217.d3c42f1.drv' failed to build
```
