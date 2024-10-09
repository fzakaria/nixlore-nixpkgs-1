From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] overrideLibcxx: avoid overriding a stdenv that already has an override
Date: Wed, 09 Oct 2024 02:15:17 +0000
Message-ID: <347388.patch.16f57bc53859@nixpkgs.nixlore.dev>
In-Reply-To: <347388@nixpkgs.nixlore.dev>
References: <347388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347388/commits/16f57bc538593663539d2e46d34529a3bd0c6934
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Take advantage of the fact that an overriden libc++ has the “system”
version prepended to the new version, so it doesn’t get overriden again.
---
 pkgs/stdenv/adapters.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
index c5815d483bde..e526a7a44bac 100644
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -60,6 +60,7 @@ rec {
     assert lib.versionAtLeast stdenv.cc.libcxx.version "12";
     let
       llvmLibcxxVersion = lib.getVersion llvmLibcxx;
+      stdenvLibcxxVersion = lib.getVersion stdenvLibcxx;
 
       stdenvLibcxx = pkgs.stdenv.cc.libcxx;
       llvmLibcxx = stdenv.cc.libcxx;
@@ -74,12 +75,16 @@ rec {
         ln -s '${lib.getDev llvmLibcxx}/include' "$dev/include"
       '';
     in
-    overrideCC stdenv (stdenv.cc.override {
-      inherit libcxx;
-      extraPackages = [
-        pkgs.buildPackages.targetPackages."llvmPackages_${lib.versions.major llvmLibcxxVersion}".compiler-rt
-      ];
-    });
+    # Check the version for the stdenv’s libc++ version to avoid trying to override it multiple times.
+    if lib.hasPrefix stdenvLibcxxVersion llvmLibcxxVersion then
+      stdenv
+    else
+      overrideCC stdenv (stdenv.cc.override {
+        inherit libcxx;
+        extraPackages = [
+          pkgs.buildPackages.targetPackages."llvmPackages_${lib.versions.major llvmLibcxxVersion}".compiler-rt
+        ];
+      });
 
   # Override the setup script of stdenv.  Useful for testing new
   # versions of the setup script without causing a rebuild of
