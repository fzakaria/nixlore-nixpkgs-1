From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qemu: fix static build
Date: Sat, 14 Sep 2024 20:03:20 +0000
Message-ID: <333923.rc1759800598@nixpkgs.nixlore.dev>
In-Reply-To: <333923.rc1759769077@nixpkgs.nixlore.dev>
References: <333923@nixpkgs.nixlore.dev> <333923.rc1759769077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333923#discussion_r1759800598
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -195,8 +206,7 @@ stdenv.mkDerivation (finalAttrs: {
>      ++ lib.optional capstoneSupport "--enable-capstone"
>      ++ lib.optional (!pluginsSupport) "--disable-plugins"
>      ++ lib.optional (!enableBlobs) "--disable-install-blobs"
> -    ++ lib.optional userOnly "--disable-system"
> -    ++ lib.optional stdenv.hostPlatform.isStatic "--static";

well I don't know. Here is an excerpt of meson.log:
```
Running compile:
Working directory:  /build/qemu-9.1.0/build/meson-private/tmpyireszaj
Code:

        #ifdef __has_include
         #if !__has_include("libaio.h")
          #error "Header 'libaio.h' could not be found"
         #endif
        #else
         #include <libaio.h>
        #endif
-----------
Command line: `x86_64-unknown-linux-musl-gcc -m64 /build/qemu-9.1.0/build/meson-private/tmpyireszaj/testfile.c -E -P -D_FILE_OFFSET_BITS=64 -P -O0 -std=gnu11` -> 0
Has header "libaio.h" : YES 

../meson.build:1031:14: ERROR: C prefer_static library 'aio' not found
```
corresponding to https://github.com/qemu/qemu/blob/master/meson.build#L1045

It might be that cc.find_library is broken in meson when prefer_static is true.
