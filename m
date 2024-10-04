From: =?utf-8?q?=C3=89lise?= <elise@souche.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mininet: fix dependencies
Date: Fri, 04 Oct 2024 17:04:23 +0000
Message-ID: <346470.patch.2c905fffd91b@nixpkgs.nixlore.dev>
In-Reply-To: <346470@nixpkgs.nixlore.dev>
References: <346470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346470/commits/2c905fffd91b00a2838b8ea9ea680f653def6753
X-GitHub-Login: elisesouche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/virtualization/mininet/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/virtualization/mininet/default.nix b/pkgs/tools/virtualization/mininet/default.nix
index 3d7339bf56b6..a04859cc1089 100644
--- a/pkgs/tools/virtualization/mininet/default.nix
+++ b/pkgs/tools/virtualization/mininet/default.nix
@@ -13,7 +13,11 @@
 }:
 
 let
-  pyEnv = python3.withPackages(ps: [ ps.setuptools ]);
+  pyEnv = python3.withPackages(ps: [
+    ps.setuptools
+    ps.packaging
+    ps.distutils
+  ]);
 
   telnet = runCommand "inetutils-telnet"
     { }
@@ -53,7 +57,7 @@ stdenv.mkDerivation rec {
   pythonPath = [ python3.pkgs.setuptools ];
   nativeBuildInputs = [ help2man makeWrapper python3.pkgs.wrapPython ];
 
-  propagatedBuildInputs = [ python3 which ];
+  propagatedBuildInputs = [ pyEnv which ];
 
   installTargets = [ "install-mnexec" "install-manpages" ];
 
