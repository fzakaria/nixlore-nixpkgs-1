From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/16] chromium: don't use pkgsBuildTarget
Date: Thu, 21 Nov 2024 15:25:07 +0000
Message-ID: <357925.patch.22bf97709c47@nixpkgs.nixlore.dev>
In-Reply-To: <357925@nixpkgs.nixlore.dev>
References: <357925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357925/commits/22bf97709c47dcea322cf2bd339a15b2d53fffd3
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure this was a mistake — in Nixpkgs the target platform is
the platform that the program being built should output executables
for — i.e., it's only relevant for a compiler, which Chromium is not.

Tested that cross-compilation of Electron still works.

(cherry picked from commit a269b980e929a1b39fa2f26428cb78a3dc78090d)
---
 pkgs/applications/networking/browsers/chromium/common.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 93c91a878f42..0fa50455b3a5 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -3,7 +3,6 @@
 , buildPackages
 , buildPlatform
 , pkgsBuildBuild
-, pkgsBuildTarget
 # Channel data:
 , channel, upstream-info
 # Helper functions:
@@ -384,8 +383,8 @@ let
     llvmCcAndBintools = symlinkJoin {
       name = "llvmCcAndBintools";
       paths = [
-        pkgsBuildTarget.${llvmPackages_attrName}.llvm
-        pkgsBuildTarget.${llvmPackages_attrName}.stdenv.cc
+        buildPackages.${llvmPackages_attrName}.llvm
+        buildPackages.${llvmPackages_attrName}.stdenv.cc
       ];
     };
 
