From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] android-translation-layer: init at 0-unstable-2025-07-14
Date: Tue, 29 Jul 2025 16:00:00 +0000
Message-ID: <357220.c3133146322@nixpkgs.nixlore.dev>
In-Reply-To: <357220@nixpkgs.nixlore.dev>
References: <357220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357220#issuecomment-3133146322
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build for me:
```
trouble writing output: excess write of 8
make: *** [build/core/host_dalvik_java_library.mk:105: out/host/common/obj/JAVA_LIBRARIES/core-oj-hostdex_intermediates/classes.dex] Error 2
error: Cannot build '/nix/store/p0s07ihzywdbn5pm2dbca2bkncp9zlyb-art-standalone-0-unstable-2025-07-09.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/n5wz2s1w8z6ryvjlz5ldy00rxiwyygsp-art-standalone-0-unstable-2025-07-09
       Last 25 log lines:
       > art/runtime/entrypoints/quick/quick_trampoline_entrypoints.cc:2389:12: note: 'cookie' was declared here
       >  2389 |   uint32_t cookie;
       >       |            ^~~~~~
       > Host Jar: core-all-hostdex (out/host/common/obj/JAVA_LIBRARIES/core-all-hostdex_intermediates/javalib.jar)
       > host Java: core-oj-hostdex (out/host/common/obj/JAVA_LIBRARIES/core-oj-hostdex_intermediates/classes)
       > host SharedLib: libart (out/host/linux-x86/obj/lib/libart.so)
       > Install: out/host/linux-x86/lib64/libart.so
       > host SharedLib: libart-compiler (out/host/linux-x86/obj/lib/libart-compiler.so)
       > host SharedLib: libopenjdkjvm (out/host/linux-x86/obj/lib/libopenjdkjvm.so)
       > host SharedLib: libopenjdk (out/host/linux-x86/obj/lib/libopenjdk.so)
       > Install: out/host/linux-x86/lib64/libopenjdkjvm.so
       > Install: out/host/linux-x86/lib64/libopenjdk.so
       > Install: out/host/linux-x86/lib64/libart-compiler.so
       > host Executable: dex2oat (out/host/linux-x86/obj/EXECUTABLES/dex2oat_intermediates/dex2oat)
       > Install: out/host/linux-x86/bin/dex2oat
       > Note: Some input files use or override a deprecated API.
       > Note: Recompile with -Xlint:deprecation for details.
       > Note: Some input files use unchecked or unsafe operations.
       > Note: Recompile with -Xlint:unchecked for details.
       > Copying: out/host/common/obj/JAVA_LIBRARIES/core-oj-hostdex_intermediates/classes-jarjar.jar
       > Copying: out/host/common/obj/JAVA_LIBRARIES/core-oj-hostdex_intermediates/classes.jar
       > target Dex: core-oj-hostdex
       >
       > trouble writing output: excess write of 8
       > make: *** [build/core/host_dalvik_java_library.mk:105: out/host/common/obj/JAVA_LIBRARIES/core-oj-hostdex_intermediates/classes.dex] Error 2
       For full logs, run:
         nix log /nix/store/p0s07ihzywdbn5pm2dbca2bkncp9zlyb-art-standalone-0-unstable-2025-07-09.drv
error: Cannot build '/nix/store/5wg8v05sbzqkvsbq7mia96p2f586h8sp-android-translation-layer-0-unstable-2025-07-14.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/zyk2d5dcrgwp2zg253p4hv9crxv3gd6i-android-translation-layer-0-unstable-2025-07-14
```

Tried it twice and got the same error both times.
