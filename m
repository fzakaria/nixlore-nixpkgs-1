From: "TimShilov" <TimShilov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] taskwarrior3: 3.1.0 -> 3.2.0
Date: Fri, 15 Nov 2024 17:14:00 +0000
Message-ID: <356198.c2479468274@nixpkgs.nixlore.dev>
In-Reply-To: <356198@nixpkgs.nixlore.dev>
References: <356198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356198#issuecomment-2479468274
X-GitHub-Login: TimShilov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried testing the build but for some reason I'm getting the following error:
```
$ nix build --file /nix/store/0nmjnwymxxvvq1lccjfdlar4v3qnhdph-nixpkgs-review-2.12.0/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/Users/tim/.cache/nixpkgs-review/pr-356198-2/nixpkgs nixpkgs-overlays=/tmp/tmp0piq6p39' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --argstr local-system aarch64-darwin --argstr nixpkgs-path /Users/tim/.cache/nixpkgs-review/pr-356198-2/nixpkgs --argstr nixpkgs-config-path /tmp/tmpu78p3jjn.nix --argstr attrs-path /Users/tim/.cache/nixpkgs-review/pr-356198-2/attrs.nix
error: builder for '/nix/store/0z9bs8wmia3wi81a7256dsfag1s8vxc5-taskwarrior-3.2.0.drv' failed with exit code 2;
       last 25 log lines:
       >    Compiling google-cloud-storage v0.15.0
       >    Compiling ureq v2.10.1
       >    Compiling strum_macros v0.25.3
       >    Compiling chrono v0.4.38
       > error: download of config.json failed
       >
       > Caused by:
       >   failed to download from `https://index.crates.io/config.json`
       >
       > Caused by:
       >   [6] Could not resolve hostname (Could not resolve host: index.crates.io)
       > make[2]: *** [src/taskchampion-cpp/CMakeFiles/cxxbridge_v1.0.128.dir/build.make:74: corrosion/cxxbridge_v1.0.128/bin/cxxbridge] Error 101
       > make[1]: *** [CMakeFiles/Makefile2:617: src/taskchampion-cpp/CMakeFiles/cxxbridge_v1.0.128.dir/all] Error 2
       > make[1]: *** Waiting for unfinished jobs....
       >    Compiling taskchampion-lib v0.1.0 (/tmp/nix-build-taskwarrior-3.2.0.drv-0/source/src/taskchampion-cpp)
       >    Compiling uuid v1.11.0
       >    Compiling cxxbridge-macro v1.0.128
       >    Compiling byteorder v1.5.0
       >    Compiling strum v0.25.0
       >    Compiling rusqlite v0.29.0
       >    Compiling taskchampion v0.9.0
       >     Finished `release` profile [optimized] target(s) in 46.06s
       > Copying byproducts `libtaskchampion_lib.a` to /tmp/nix-build-taskwarrior-3.2.0.drv-0/source/build/src/taskchampion-cpp
       > [ 13%] Built target _cargo-build_taskchampion_lib
       > make: *** [Makefile:166: all] Error 2
       For full logs, run 'nix log /nix/store/0z9bs8wmia3wi81a7256dsfag1s8vxc5-taskwarrior-3.2.0.drv'.
error: 1 dependencies of derivation '/nix/store/h0w9bw34dzkidsfl6f12a9byna5l6ib6-review-shell.drv' failed to build
```

Not sure what's going on there. Maybe a network issue on my side, I will dig it a bit later.
