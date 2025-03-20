From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] zvbi: 0.2.43 -> 0.2.44
Date: Thu, 20 Mar 2025 00:08:01 +0000
Message-ID: <391408.patch.0f01cbd30c64@nixpkgs.nixlore.dev>
In-Reply-To: <391408@nixpkgs.nixlore.dev>
References: <391408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391408/commits/0f01cbd30c645ab7f42d15d05d3c5bb541291b2a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/zapping-vbi/zvbi/compare/v0.2.43...v0.2.44
(cherry picked from commit 782ce14c00fd78b9f1967a6206e4b0f472e6ce80)
---
 pkgs/by-name/zv/zvbi/musl-x86_64.patch | 81 --------------------------
 pkgs/by-name/zv/zvbi/package.nix       |  7 +--
 2 files changed, 2 insertions(+), 86 deletions(-)
 delete mode 100644 pkgs/by-name/zv/zvbi/musl-x86_64.patch

diff --git a/pkgs/by-name/zv/zvbi/musl-x86_64.patch b/pkgs/by-name/zv/zvbi/musl-x86_64.patch
deleted file mode 100644
index c212a63f1bcc..000000000000
--- a/pkgs/by-name/zv/zvbi/musl-x86_64.patch
+++ /dev/null
@@ -1,81 +0,0 @@
-From ae143105863a9b8ecc9e46b91df011360e617f8f Mon Sep 17 00:00:00 2001
-From: Alyssa Ross <hi@alyssa.is>
-Date: Fri, 20 Dec 2024 16:14:08 +0100
-Subject: [PATCH] Use standard va_copy(), not GNU __va_copy()
-
-va_copy() was standardized in C99.  My musl toolchain provides
-va_copy(), not __va_copy().  The Glibc documentation recommends
-using va_copy() if defined, and otherwise falling back to an
-assignment.
-
-Link: https://sourceware.org/glibc/manual/2.40/html_node/Argument-Macros.html#index-va_005fcopy-1
----
- src/export.c | 4 ++--
- src/misc.c   | 4 ++--
- src/misc.h   | 6 +++---
- 3 files changed, 7 insertions(+), 7 deletions(-)
-
-diff --git a/src/export.c b/src/export.c
-index beb325f..26ae63a 100644
---- a/src/export.c
-+++ b/src/export.c
-@@ -1472,7 +1472,7 @@ vbi_export_vprintf		(vbi_export *		e,
- 		return TRUE;
- 	}
- 
--	__va_copy (ap2, ap);
-+	va_copy (ap2, ap);
- 
- 	offset = e->buffer.offset;
- 
-@@ -1509,7 +1509,7 @@ vbi_export_vprintf		(vbi_export *		e,
- 		}
- 
- 		/* vsnprintf() may advance ap. */
--		__va_copy (ap, ap2);
-+		va_copy (ap, ap2);
- 	}
- 
- 	_vbi_export_malloc_error (e);
-diff --git a/src/misc.c b/src/misc.c
-index 834cc89..288f83d 100644
---- a/src/misc.c
-+++ b/src/misc.c
-@@ -156,7 +156,7 @@ _vbi_vasprintf			(char **		dstp,
- 	buf = NULL;
- 	size = 64;
- 
--	__va_copy (ap2, ap);
-+	va_copy (ap2, ap);
- 
- 	for (;;) {
- 
-@@ -183,7 +183,7 @@ _vbi_vasprintf			(char **		dstp,
- 		}
- 
- 		/* vsnprintf() may advance ap. */
--		__va_copy (ap, ap2);
-+		va_copy (ap, ap2);
- 	}
- 
- 	vbi_free (buf);
-diff --git a/src/misc.h b/src/misc.h
-index 107a982..dbe91b8 100644
---- a/src/misc.h
-+++ b/src/misc.h
-@@ -423,9 +423,9 @@ _vbi_time_max			(void)
- }
- #endif
- 
--/* __va_copy is a GNU extension. */
--#ifndef __va_copy
--#  define __va_copy(ap1, ap2) do { ap1 = ap2; } while (0)
-+/* va_copy is C99. */
-+#ifndef va_copy
-+#  define va_copy(ap1, ap2) do { ap1 = ap2; } while (0)
- #endif
- 
- /* Use this instead of strncpy(). strlcpy() is a BSD extension. */
--- 
-2.47.0
-
diff --git a/pkgs/by-name/zv/zvbi/package.nix b/pkgs/by-name/zv/zvbi/package.nix
index 95dcc01916e6..6a175b2ff291 100644
--- a/pkgs/by-name/zv/zvbi/package.nix
+++ b/pkgs/by-name/zv/zvbi/package.nix
@@ -12,18 +12,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zvbi";
-  version = "0.2.43";
+  version = "0.2.44";
 
   src = fetchFromGitHub {
     owner = "zapping-vbi";
     repo = "zvbi";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Pj37lJSa1spjC/xrf+yu/ecFCuajb8ingszp6ib2WC8=";
+    hash = "sha256-knc9PejugU6K4EQflfz91keZr3ZJqZu2TKFQFFJrxiI=";
   };
 
-  # https://github.com/zapping-vbi/zvbi/pull/54
-  patches = [ ./musl-x86_64.patch ];
-
   nativeBuildInputs = [
     autoreconfHook
     validatePkgConfig
