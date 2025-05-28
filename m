From: "Leo Soares" <leojrfs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] file: add patch to fix stack overrun issue
Date: Wed, 28 May 2025 19:20:10 +0000
Message-ID: <411845.patch.95b17270b98d@nixpkgs.nixlore.dev>
In-Reply-To: <411845@nixpkgs.nixlore.dev>
References: <411845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411845/commits/95b17270b98d5baa22dfe96f01c8a5a8895657ea
X-GitHub-Login: leojrfs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was fixed upstream but not yet released.

Issue: https://bugs.astron.com/view.php?id=638
Fix: https://github.com/file/file/commit/FILE5_46-7-gb3384a1f
---
 ...4a1f-PR-579-net147-Fix-stack-overrun.patch | 31 +++++++++++++++++++
 pkgs/tools/misc/file/default.nix              |  6 ++++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/tools/misc/file/FILE5_46-7-gb3384a1f-PR-579-net147-Fix-stack-overrun.patch

diff --git a/pkgs/tools/misc/file/FILE5_46-7-gb3384a1f-PR-579-net147-Fix-stack-overrun.patch b/pkgs/tools/misc/file/FILE5_46-7-gb3384a1f-PR-579-net147-Fix-stack-overrun.patch
new file mode 100644
index 000000000000..cfab0c1364f9
--- /dev/null
+++ b/pkgs/tools/misc/file/FILE5_46-7-gb3384a1f-PR-579-net147-Fix-stack-overrun.patch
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
diff --git a/pkgs/tools/misc/file/default.nix b/pkgs/tools/misc/file/default.nix
index 40becb915e1f..f486290dad5c 100644
--- a/pkgs/tools/misc/file/default.nix
+++ b/pkgs/tools/misc/file/default.nix
@@ -26,6 +26,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-ycx3x8VgxUMTXtxVWvYJ1WGdvvARmX6YjOQKPXXYYIg=";
   };
 
+  patches = [
+    # https://github.com/file/file/commit/FILE5_46-7-gb3384a1f
+    # https://bugs.astron.com/view.php?id=638
+    ./FILE5_46-7-gb3384a1f-PR-579-net147-Fix-stack-overrun.patch
+  ];
+
   outputs = [
     "out"
     "dev"
