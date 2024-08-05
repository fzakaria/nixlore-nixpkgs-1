From: "harrys522" <hsackman@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] fixed xnode admin package so that it installs with new dependencies (studio mode)
Date: Mon, 05 Aug 2024 04:06:50 +0000
Message-ID: <332392.patch.3839d7331c3c@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/3839d7331c3c538eb093c5cc7d6d218560079976
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 packages/iso.nix                 |  2 +-
 packages/xnode-admin/default.nix | 20 +++++++++++---------
 2 files changed, 12 insertions(+), 10 deletions(-)

diff --git a/packages/iso.nix b/packages/iso.nix
index 8e45b1717b0a..6ab03280626a 100644
--- a/packages/iso.nix
+++ b/packages/iso.nix
@@ -33,7 +33,7 @@ let
         systemPackages = with pkgs; [
           prometheus
           grafana
-#          (callPackage ./xnode-admin {})
+          (callPackage ./xnode-admin {})
 #          (callPackage ./openmesh-core {})
         ];
       };
diff --git a/packages/xnode-admin/default.nix b/packages/xnode-admin/default.nix
index a948994ce7bd..530a94a02f12 100644
--- a/packages/xnode-admin/default.nix
+++ b/packages/xnode-admin/default.nix
@@ -1,8 +1,8 @@
-{ pkgs
-, lib ? pkgs.lib
-, stdenv ? pkgs.stdenv
+{ pkgs 
+, lib ? lib
+, stdenv ? stdenv
+, fetchFromGitHub ? fetchFromGitHub
 , python3Packages ? pkgs.python3Packages
-, fetchFromGitHub ? pkgs.fetchFromGitHub
 }:
 
 python3Packages.buildPythonPackage rec {
@@ -13,15 +13,17 @@ python3Packages.buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "Openmesh-Network";
     repo = pname;
-    rev = "572ef943713fda0ef7a90f59b43980b7307f2b15";
-    sha256 = "u6zZKe+E9QgbcJfAJzrCakLsny8tb+b54mIpozRx0Vc=";
+    rev = "96ee992e5f2cc95672964d7f5a55168549e501d4";
+    sha256 = "0p11b039vfn9696zrnl1hl6hrm60mpkhg76jrwk57rg29vy1lcfv";
   };
   nativeBuildInputs = [
-    pkgs.python311Packages.hatchling
+    python3Packages.hatchling
   ];
 
-  propagatedBuildInputs = [
-    pkgs.python311Packages.gitpython
+  propagatedBuildInputs = with python3Packages; [
+    gitpython
+    psutil
+    requests
   ];
 
   meta = with lib; {
