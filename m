From: "Brian McKenna" <brian@brianmckenna.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] cygwin: remove old w32api, it's in mingw-w64
Date: Thu, 07 Nov 2024 04:29:24 +0000
Message-ID: <354137.patch.e670bc62dda2@nixpkgs.nixlore.dev>
In-Reply-To: <354137@nixpkgs.nixlore.dev>
References: <354137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354137/commits/e670bc62dda26d65b9a476f28c061721b61e8bb0
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/windows/default.nix          |  1 -
 .../os-specific/windows/mingw-w64/default.nix |  5 +++--
 pkgs/os-specific/windows/w32api/default.nix   | 21 -------------------
 3 files changed, 3 insertions(+), 24 deletions(-)
 delete mode 100644 pkgs/os-specific/windows/w32api/default.nix

diff --git a/pkgs/os-specific/windows/default.nix b/pkgs/os-specific/windows/default.nix
index 3e7fd4912060..e886ce2c6b6f 100644
--- a/pkgs/os-specific/windows/default.nix
+++ b/pkgs/os-specific/windows/default.nix
@@ -15,7 +15,6 @@ lib.makeScope newScope (
 
     dlfcn = callPackage ./dlfcn { };
 
-    w32api = callPackage ./w32api { };
     cygwin_headers = callPackage ./cygwin/headers.nix { };
 
     mingwrt = callPackage ./mingwrt { };
diff --git a/pkgs/os-specific/windows/mingw-w64/default.nix b/pkgs/os-specific/windows/mingw-w64/default.nix
index d8103d7b8d37..1f2b04d7a89f 100644
--- a/pkgs/os-specific/windows/mingw-w64/default.nix
+++ b/pkgs/os-specific/windows/mingw-w64/default.nix
@@ -22,8 +22,9 @@ stdenv.mkDerivation {
   ];
 
   configureFlags = [
-    (lib.enableFeature true "idl")
-    (lib.enableFeature true "secure-api")
+    (lib.enableFeature stdenv.targetPlatform.isMinGW "idl")
+    (lib.enableFeature stdenv.targetPlatform.isMinGW "secure-api")
+    (lib.enableFeature stdenv.targetPlatform.isCygwin "w32api")
     (lib.withFeatureAs true "default-msvcrt" crt)
 
     # Including other architectures causes errors with invalid asm
diff --git a/pkgs/os-specific/windows/w32api/default.nix b/pkgs/os-specific/windows/w32api/default.nix
deleted file mode 100644
index e36833852566..000000000000
--- a/pkgs/os-specific/windows/w32api/default.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{
-  stdenv,
-  fetchurl,
-  lib,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "w32api";
-  version = "3.17-2";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/mingw/MinGW/Base/w32api/w32api-${lib.versions.majorMinor version}/w32api-${version}-mingw32-src.tar.lzma";
-    sha256 = "09rhnl6zikmdyb960im55jck0rdy5z9nlg3akx68ixn7khf3j8wb";
-  };
-
-  meta = {
-    platforms = lib.platforms.windows;
-  };
-
-  dontStrip = true;
-}
