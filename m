From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rstudio: build as electron app, add darwin support
Date: Wed, 19 Feb 2025 15:43:35 +0000
Message-ID: <362637.c2669033020@nixpkgs.nixlore.dev>
In-Reply-To: <362637@nixpkgs.nixlore.dev>
References: <362637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362637#issuecomment-2669033020
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried to build on `aarch64-darwin` and got the following:

```


BUILD SUCCESSFUL
Total time: 2 minutes 23 seconds
[100%] Built target gwt_build
[100%] Building desktop (Electron arm64)
no such file or directory
make[2]: *** [src/node/desktop/CMakeFiles/electron_build.dir/build.make:150: /tmp/nix-build-RStudio-2024.04.2+764.drv-0/source/src/node/desktop/out] Error 1
make[1]: *** [CMakeFiles/Makefile2:1074: src/node/desktop/CMakeFiles/electron_build.dir/all] Error 2
make: *** [Makefile:156: all] Error 2
error: builder for '/nix/store/vmihfyyqybrks3ls30fm8dnv5jyqfbbl-RStudio-2024.04.2+764.drv' failed with exit code 2;
       last 25 log lines:
       >      [exec] ✓ 2726 modules transformed.
       >      [exec] rendering chunks...
       >      [exec] dist-rstudio/panmirror.js   4888.97 KiB / gzip: 997.13 KiB
       >      [exec] dist-rstudio/panmirror.js.map 8575.87 KiB
       >      [exec] Done in 11.74s.
       >      [copy] Copying 2 files to /private/tmp/nix-build-RStudio-2024.04.2+764.drv-0/source/src/gwt/www/js/panmirror
       >      [java] Compiling module org.rstudio.studio.RStudio
       >      [java]    Compiling 1 permutation
       >      [java]       Compiling permutation 0...
       >      [java]    Compile of permutations succeeded
       >      [java]    Compilation succeeded -- 112,059s
       >      [java] Linking into /private/tmp/nix-build-RStudio-2024.04.2+764.drv-0/source/src/gwt/www/rstudio; Writing extras to /private/tmp/nix-build-RStudio-2024.04.2+764.drv-0/source/src/gwt/extras/rstudio
       >      [java]    Link succeeded
       >      [java]    Linking succeeded -- 1,358s
       >
       > build:
       >
       > BUILD SUCCESSFUL
       > Total time: 2 minutes 23 seconds
       > [100%] Built target gwt_build
       > [100%] Building desktop (Electron arm64)
       > no such file or directory
       > make[2]: *** [src/node/desktop/CMakeFiles/electron_build.dir/build.make:150: /tmp/nix-build-RStudio-2024.04.2+764.drv-0/source/src/node/desktop/out] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:1074: src/node/desktop/CMakeFiles/electron_build.dir/all] Error 2
       > make: *** [Makefile:156: all] Error 2
       For full logs, run:
         nix log /nix/store/vmihfyyqybrks3ls30fm8dnv5jyqfbbl-RStudio-2024.04.2+764.drv
```
