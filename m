From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/27] chuck: 1.4.2.0 -> 1.5.5.5, fix build w/ glibc-2.42
Date: Wed, 05 Feb 2025 08:58:14 +0000
Message-ID: <379542.patch.96a5f202c4b7@nixpkgs.nixlore.dev>
In-Reply-To: <379542@nixpkgs.nixlore.dev>
References: <379542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379542/commits/96a5f202c4b7ae035f9aa355f90755554f7392ea
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing Hydra build: https://hydra.nixos.org/build/308304933
ChangeLog: https://chuck.stanford.edu/release/VERSIONS
---
 pkgs/applications/audio/chuck/darwin-limits.patch | 13 -------------
 pkgs/applications/audio/chuck/default.nix         |  6 ++----
 2 files changed, 2 insertions(+), 17 deletions(-)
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
index c8bac3d8d664..f8b1dad22672 100644
--- a/pkgs/applications/audio/chuck/default.nix
+++ b/pkgs/applications/audio/chuck/default.nix
@@ -12,12 +12,12 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "1.4.2.0";
+  version = "1.5.5.5";
   pname = "chuck";
 
   src = fetchurl {
     url = "http://chuck.cs.princeton.edu/release/files/chuck-${version}.tgz";
-    sha256 = "sha256-hIwsC9rYgXWSTFqUufKGqoT0Gnsf4nR4KQ0iSVbj8xg=";
+    sha256 = "sha256-fxbTW0wcKn1q6psRhhCe6pHFJTPFfZUTCmlGr7gFoRU=";
   };
 
   nativeBuildInputs = [
@@ -32,8 +32,6 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ libsndfile ] ++ lib.optional (!stdenv.hostPlatform.isDarwin) alsa-lib;
 
-  patches = [ ./darwin-limits.patch ];
-
   makeFlags = [
     "-C src"
     "DESTDIR=$(out)/bin"
