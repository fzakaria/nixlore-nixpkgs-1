From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dxvk: change targetPlatform to hostPlatform
Date: Mon, 13 Nov 2023 20:16:15 +0000
Message-ID: <267291.patch.47e2c4fbc8a0@nixpkgs.nixlore.dev>
In-Reply-To: <267291@nixpkgs.nixlore.dev>
References: <267291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267291/commits/47e2c4fbc8a01dd1127a834102076fb5af1e46a0
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

stdenv.targetPlatform really shouldn't be used by software that
doesn't generate or manipulate binaries; I think the package was
using the wrong platform.
---
 pkgs/by-name/dx/dxvk_1/package.nix | 2 +-
 pkgs/by-name/dx/dxvk_2/package.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dx/dxvk_1/package.nix b/pkgs/by-name/dx/dxvk_1/package.nix
index 44a39eeaba25..45cf7ba92a51 100644
--- a/pkgs/by-name/dx/dxvk_1/package.nix
+++ b/pkgs/by-name/dx/dxvk_1/package.nix
@@ -10,7 +10,7 @@
 }:
 
 let
-  isCross = stdenv.hostPlatform != stdenv.targetPlatform;
+  isCross = stdenv.hostPlatform != stdenv.buildPlatform;
 in
 stdenv.mkDerivation (finalAttrs:  {
   pname = "dxvk";
diff --git a/pkgs/by-name/dx/dxvk_2/package.nix b/pkgs/by-name/dx/dxvk_2/package.nix
index e1fa64ffee05..14ed87dc4f56 100644
--- a/pkgs/by-name/dx/dxvk_2/package.nix
+++ b/pkgs/by-name/dx/dxvk_2/package.nix
@@ -19,7 +19,7 @@
 assert !sdl2Support || !glfwSupport;
 
 let
-  isCross = stdenv.hostPlatform != stdenv.targetPlatform;
+  isCross = stdenv.hostPlatform != stdenv.buildPlatform;
   isWindows = stdenv.hostPlatform.uname.system == "Windows";
 in
 stdenv.mkDerivation (finalAttrs:  {
