From: "alyaeanyx" <alyaeanyx@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] file: backport buffer overflow fix
Date: Sat, 17 May 2025 13:37:35 +0000
Message-ID: <407963.patch.80c842b5a8b7@nixpkgs.nixlore.dev>
In-Reply-To: <407963@nixpkgs.nixlore.dev>
References: <407963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407963/commits/80c842b5a8b711a8e9f20912e661b7814863fe41
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

file 5.46 introduced a buffer overflow issue which causes crashes for some binaries built with Yocto:
https://bugs.astron.com/view.php?id=579
https://bugs.astron.com/view.php?id=641

On our side, this made the builds for `remarkable-toolchain` and `remarkable2-toolchain` fail:
https://hydra.nixos.org/build/297237984/nixlog/1
https://hydra.nixos.org/build/297237985/nixlog/1

The issue was fixed in a commit back in December 2024 (https://github.com/file/file/commit/b3384a1fbfa1fee99986e5750ab8e700de4f24ad), but no new version has been released yet. This PR backports the fix. I manually verified that the patched `file` doesn't fail for the problematic binaries anymore.
---
 pkgs/tools/misc/file/default.nix             |  4 +++
 pkgs/tools/misc/file/fix-stack-overrun.patch | 31 ++++++++++++++++++++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/tools/misc/file/fix-stack-overrun.patch

diff --git a/pkgs/tools/misc/file/default.nix b/pkgs/tools/misc/file/default.nix
index c9f0f0f859bf..60337c8c36c5 100644
--- a/pkgs/tools/misc/file/default.nix
+++ b/pkgs/tools/misc/file/default.nix
@@ -43,6 +43,10 @@ stdenv.mkDerivation (finalAttrs: {
     #
     # https://github.com/NixOS/nixpkgs/pull/402318#issuecomment-2881163359
     ./32-bit-time_t.patch
+
+    # Backported fix for a buffer overflow issue. Should be removed with the next version bump.
+    # https://github.com/file/file/commit/b3384a1fbfa1fee99986e5750ab8e700de4f24ad.patch
+    ./fix-stack-overrun.patch
   ];
 
   strictDeps = true;
diff --git a/pkgs/tools/misc/file/fix-stack-overrun.patch b/pkgs/tools/misc/file/fix-stack-overrun.patch
new file mode 100644
index 000000000000..cfab0c1364f9
--- /dev/null
+++ b/pkgs/tools/misc/file/fix-stack-overrun.patch
@@ -0,0 +1,31 @@
+From b3384a1fbfa1fee99986e5750ab8e700de4f24ad Mon Sep 17 00:00:00 2001
+From: Christos Zoulas <christos@zoulas.com>
+Date: Thu, 5 Dec 2024 18:35:40 +0000
+Subject: [PATCH] PR/579: net147: Fix stack overrun.
+
+---
+ src/readelf.c | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/src/readelf.c b/src/readelf.c
+index fe4cf54138..d209d86dfb 100644
+--- a/src/readelf.c
++++ b/src/readelf.c
+@@ -27,7 +27,7 @@
+ #include "file.h"
+ 
+ #ifndef lint
+-FILE_RCSID("@(#)$File: readelf.c,v 1.196 2024/11/11 15:49:11 christos Exp $")
++FILE_RCSID("@(#)$File: readelf.c,v 1.197 2024/12/05 18:35:40 christos Exp $")
+ #endif
+ 
+ #ifdef BUILTIN_ELF
+@@ -1726,7 +1726,7 @@ dophn_exec(struct magic_set *ms, int clazz, int swap, int fd, off_t off,
+ 	Elf64_Phdr ph64;
+ 	const char *linking_style;
+ 	unsigned char nbuf[NBUFSIZE];
+-	char interp[128];
++	char interp[NBUFSIZE];
+ 	ssize_t bufsize;
+ 	size_t offset, align, need = 0;
+ 	int pie = 0, dynamic = 0;
