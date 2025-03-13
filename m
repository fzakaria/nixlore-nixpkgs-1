From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] svt-av1-psy: use external cpuinfo library
Date: Thu, 13 Mar 2025 18:32:33 +0000
Message-ID: <389589.patch.1c5fabce1a4c@nixpkgs.nixlore.dev>
In-Reply-To: <389589@nixpkgs.nixlore.dev>
References: <389589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389589/commits/1c5fabce1a4c78f5f8fea2a1dd77270c189c3e33
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svt-av1-psy/package.nix | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sv/svt-av1-psy/package.nix b/pkgs/by-name/sv/svt-av1-psy/package.nix
index 23236f674865..379337ee53d5 100644
--- a/pkgs/by-name/sv/svt-av1-psy/package.nix
+++ b/pkgs/by-name/sv/svt-av1-psy/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   cmake,
   nasm,
+  cpuinfo,
   libdovi,
   unstableGitUpdater,
 }:
@@ -21,11 +22,20 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeBuildType = "Release";
 
-  cmakeFlags = lib.mapAttrsToList lib.cmakeFeature {
-    LIBDOVI_FOUND = lib.boolToString true;
-    # enable when libhdr10plus is available
-    # LIBHDR10PLUS_RS_FOUND = lib.boolToString true;
-  };
+  cmakeFlags =
+    lib.mapAttrsToList
+      (
+        n: v:
+        lib.cmakeOptionType (builtins.typeOf v) n (
+          if builtins.isBool v then lib.boolToString v else toString v
+        )
+      )
+      {
+        USE_EXTERNAL_CPUINFO = true;
+        LIBDOVI_FOUND = true;
+        # enable when libhdr10plus is available
+        # LIBHDR10PLUS_RS_FOUND = true;
+      };
 
   nativeBuildInputs = [
     cmake
@@ -33,6 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    cpuinfo
     libdovi
   ];
 
