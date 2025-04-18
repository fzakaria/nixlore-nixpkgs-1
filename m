From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chuck: 1.4.2.0 -> 1.5.5.0
Date: Fri, 18 Apr 2025 18:08:08 +0000
Message-ID: <399810.patch.b8c5f615ca45@nixpkgs.nixlore.dev>
In-Reply-To: <399810@nixpkgs.nixlore.dev>
References: <399810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399810/commits/b8c5f615ca456cc0bf0b434d844064cd8587f35e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/chuck/darwin-limits.patch           | 13 -----------
 pkgs/applications/audio/chuck/default.nix     | 23 +++++++++----------
 2 files changed, 11 insertions(+), 25 deletions(-)
 delete mode 100644 pkgs/applications/audio/chuck/darwin-limits.patch

diff --git a/pkgs/applications/audio/chuck/darwin-limits.patch b/pkgs/applications/audio/chuck/darwin-limits.patch
deleted file mode 100644
index dc98a1726913..000000000000
--- a/pkgs/applications/audio/chuck/darwin-limits.patch
+++ /dev/null
@@ -1,13 +0,0 @@
---- a/src/core/util_string.cpp	2014-10-27 22:52:11.875981552 +0100
-+++ b/src/core/util_string.cpp	2014-10-27 22:54:18.613001994 +0100
-@@ -40,6 +40,10 @@
- #include <linux/limits.h>
- #endif // __PLATFORM_LINUX__
- 
-+#ifdef __PLATFORM_MACOSX__
-+#include <limits.h>
-+#endif // __PLATFORM_MACOSX__
-+
- #include <stdio.h>
- using namespace std;
- 
diff --git a/pkgs/applications/audio/chuck/default.nix b/pkgs/applications/audio/chuck/default.nix
index 54fe24415840..f8b93a4824a3 100644
--- a/pkgs/applications/audio/chuck/default.nix
+++ b/pkgs/applications/audio/chuck/default.nix
@@ -1,6 +1,6 @@
 {
-  stdenv,
   lib,
+  stdenv,
   fetchurl,
   alsa-lib,
   bison,
@@ -18,13 +18,13 @@
   MultitouchSupport,
 }:
 
-stdenv.mkDerivation rec {
-  version = "1.4.2.0";
+stdenv.mkDerivation (finalAttrs: {
   pname = "chuck";
+  version = "1.5.5.0";
 
   src = fetchurl {
-    url = "http://chuck.cs.princeton.edu/release/files/chuck-${version}.tgz";
-    sha256 = "sha256-hIwsC9rYgXWSTFqUufKGqoT0Gnsf4nR4KQ0iSVbj8xg=";
+    url = "http://chuck.cs.princeton.edu/release/files/chuck-${finalAttrs.version}.tgz";
+    hash = "sha256-jjWBCtTBybFy5+YZgPRJaUOW/AQAu1Zij69Px4f46gY=";
   };
 
   nativeBuildInputs =
@@ -51,20 +51,19 @@ stdenv.mkDerivation rec {
       MultitouchSupport
     ];
 
-  patches = [ ./darwin-limits.patch ];
-
   makeFlags = [
     "-C src"
     "DESTDIR=$(out)/bin"
   ];
+
   buildFlags = [ (if stdenv.hostPlatform.isDarwin then "mac" else "linux-alsa") ];
 
-  meta = with lib; {
+  meta = {
     description = "Programming language for real-time sound synthesis and music creation";
     homepage = "http://chuck.cs.princeton.edu";
-    license = licenses.gpl2;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ ftrvxmtrx ];
+    license = lib.licenses.gpl2;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ ftrvxmtrx ];
     mainProgram = "chuck";
   };
-}
+})
