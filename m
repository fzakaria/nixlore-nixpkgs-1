From: "harrys522" <hsackman@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] Successfully built package in testing environment.
Date: Mon, 05 Aug 2024 04:06:25 +0000
Message-ID: <332392.patch.bf035e3ae29d@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/bf035e3ae29d1598acc4c088f29d674d49922930
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 xnode-admin-service/default.nix | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/xnode-admin-service/default.nix b/xnode-admin-service/default.nix
index d791f6c74ee4..09a29d351c4d 100644
--- a/xnode-admin-service/default.nix
+++ b/xnode-admin-service/default.nix
@@ -1,6 +1,11 @@
-{ pkgs, lib, stdenv, buildPythonPackage, fetchFromGitHub, py,  }:
+{ pkgs ? import <nixpkgs> { system = builtins.currentSystem; }
+, lib ? pkgs.lib
+, stdenv ? pkgs.stdenv
+, python3Packages ? pkgs.python3Packages
+, fetchFromGitHub ? pkgs.fetchFromGitHub
+}:
 
-buildPythonPackage rec {
+python3Packages.buildPythonPackage rec {
   pname = "xnode-admin";
   version = "0.0.0";
   format = "pyproject";
@@ -8,18 +13,23 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "Openmesh-Network";
     repo = pname;
-    rev = "v${version}";
-    sha256 = "09lr38d9f9y9dk7g0mjhwx3qsg8dv12pdrpqb888k2njjk7a862r"; # Unfinished commit
+    rev = "8a6e20a74ee62ea88d3374d94de3dad7fa1abdb6";
+    sha256 = "1a16kf0rxvjmwhwgmflk3qffjcs82h3svm3z81xm9cqb7mhj4vbq"; # Unfinished commit
   };
 
+  nativeBuildInputs = [
+    pkgs.python311Packages.hatchling
+  ];
+
   propagatedBuildInputs = [
-    gitpython
+    pkgs.python311Packages.gitpython
   ];
 
+
   meta = with lib; {
       homepage = "https://openmesh.network/";
       description = "Agent service for Xnode reconfiguration and management";
-      license = with licenses; [ x ];
+      #license = with licenses; [ x ];
       maintainers = with maintainers; [ harrys522 ];
     };
 }
\ No newline at end of file
