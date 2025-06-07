From: "usertam" <code@usertam.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libfaketime: 0.9.11 (linux), 0.9.10 (darwin) -> 0.9.12
Date: Sat, 07 Jun 2025 15:56:20 +0000
Message-ID: <414782.patch.d3adf723bbca@nixpkgs.nixlore.dev>
In-Reply-To: <414782@nixpkgs.nixlore.dev>
References: <414782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414782/commits/d3adf723bbcaa4fa9d5ca1697b52dbca7b5541f4
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally we can remove those patches for good.
---
 .../0001-Remove-unsupported-clang-flags.patch | 13 -------
 pkgs/by-name/li/libfaketime/package.nix       | 34 +++----------------
 2 files changed, 5 insertions(+), 42 deletions(-)
 delete mode 100644 pkgs/by-name/li/libfaketime/0001-Remove-unsupported-clang-flags.patch

diff --git a/pkgs/by-name/li/libfaketime/0001-Remove-unsupported-clang-flags.patch b/pkgs/by-name/li/libfaketime/0001-Remove-unsupported-clang-flags.patch
deleted file mode 100644
index 7dfad4978005..000000000000
--- a/pkgs/by-name/li/libfaketime/0001-Remove-unsupported-clang-flags.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/src/Makefile b/src/Makefile
-index 2af4804..bcff809 100644
---- a/src/Makefile
-+++ b/src/Makefile
-@@ -80,7 +80,7 @@ PREFIX ?= /usr/local
- LIBDIRNAME ?= /lib/faketime
- PLATFORM ?=$(shell uname)
- 
--CFLAGS += -std=gnu99 -Wall -Wextra -Werror -Wno-nonnull-compare -DFAKE_PTHREAD -DFAKE_STAT -DFAKE_UTIME -DFAKE_SLEEP -DFAKE_TIMERS -DFAKE_INTERNAL_CALLS -fPIC -DPREFIX='"'$(PREFIX)'"' -DLIBDIRNAME='"'$(LIBDIRNAME)'"' $(FAKETIME_COMPILE_CFLAGS)
-+CFLAGS += -std=gnu99 -Wall -Wextra -DFAKE_PTHREAD -DFAKE_STAT -DFAKE_UTIME -DFAKE_SLEEP -DFAKE_TIMERS -DFAKE_INTERNAL_CALLS -fPIC -DPREFIX='"'$(PREFIX)'"' -DLIBDIRNAME='"'$(LIBDIRNAME)'"' $(FAKETIME_COMPILE_CFLAGS)
- ifeq ($(PLATFORM),SunOS)
- CFLAGS += -D__EXTENSIONS__ -D_XOPEN_SOURCE=600
- endif
diff --git a/pkgs/by-name/li/libfaketime/package.nix b/pkgs/by-name/li/libfaketime/package.nix
index 029a24c29398..bf97892dbe2c 100644
--- a/pkgs/by-name/li/libfaketime/package.nix
+++ b/pkgs/by-name/li/libfaketime/package.nix
@@ -2,48 +2,24 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   perl,
   coreutils,
 }:
-let
-  hashes = {
-    "0.9.10" = "sha256-DYRuQmIhQu0CNEboBAtHOr/NnWxoXecuPMSR/UQ/VIQ=";
-    "0.9.11" = "sha256-a0TjHYzwbkRQyvr9Sj/DqjgLBnE1Z8kjsTQxTfGqLjE=";
-  };
-in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libfaketime";
-  # 0.9.10 break dict-db-wiktionary and quartus-prime-lite on linux,
-  # and 0.9.11 break everything on darwin
-  version = if stdenv.hostPlatform.isDarwin then "0.9.10" else "0.9.11";
+  version = "0.9.12";
 
   src = fetchFromGitHub {
     owner = "wolfcw";
     repo = "libfaketime";
     tag = "v${finalAttrs.version}";
-    hash = hashes.${finalAttrs.version};
+    hash = "sha256-Hd59b7pc6GIDvRR6EEosr/f8sKuV2q7RU7gDSaGFp3Y=";
   };
 
-  patches =
-    [
-      ./nix-store-date.patch
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      (fetchpatch {
-        name = "0001-libfaketime.c-wrap-timespec_get-in-TIME_UTC-macro.patch";
-        url = "https://github.com/wolfcw/libfaketime/commit/e0e6b79568d36a8fd2b3c41f7214769221182128.patch";
-        sha256 = "sha256-KwwP76v0DXNW73p/YBvwUOPdKMAcVdbQSKexD/uFOYo=";
-      })
-      (fetchpatch {
-        name = "LFS64.patch";
-        url = "https://github.com/wolfcw/libfaketime/commit/f32986867addc9d22b0fab29c1c927f079d44ac1.patch";
-        hash = "sha256-fIXuxxcV9J2IcgwcwSrMo4maObkH9WYv1DC/wdtbq/g=";
-      })
-      # https://github.com/wolfcw/libfaketime/issues/277
-      ./0001-Remove-unsupported-clang-flags.patch
-    ];
+  patches = [
+    ./nix-store-date.patch
+  ];
 
   postPatch = ''
     patchShebangs test src
