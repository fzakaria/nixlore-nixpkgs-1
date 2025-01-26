From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.durus: fix build
Date: Sun, 26 Jan 2025 07:56:56 +0000
Message-ID: <376910.patch.6044f86729be@nixpkgs.nixlore.dev>
In-Reply-To: <376910@nixpkgs.nixlore.dev>
References: <376910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376910/commits/6044f86729beb06e24bed47f06dbc311f951d906
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/durus/default.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/durus/default.nix b/pkgs/development/python-modules/durus/default.nix
index 2c651f7b2220..d2e64bdbb4b0 100644
--- a/pkgs/development/python-modules/durus/default.nix
+++ b/pkgs/development/python-modules/durus/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  fetchpatch,
 }:
 
 buildPythonPackage rec {
@@ -14,6 +15,13 @@ buildPythonPackage rec {
     hash = "sha256:1gzxg43zawwgqjrfixvcrilwpikb1ix9b7710rsl5ffk7q50yi3c";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/nascheme/durus/commit/501a802d3763a6091b97d2f7737e59bf133e88ba.patch";
+      hash = "sha256-s4Lxuts3uVcGCrPOxrqHPS+SERJ7CH3ANBLb4dc3+mI=";
+    })
+  ];
+
   # Checks disabled due to missing python unittest framework 'sancho' in nixpkgs
   doCheck = false;
 
@@ -24,11 +32,11 @@ buildPythonPackage rec {
     "durus.sqlite_storage"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Object persistence layer";
     mainProgram = "durus";
     homepage = "https://github.com/nascheme/durus";
-    license = licenses.mit;
-    maintainers = with maintainers; [ grindhold ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ grindhold ];
   };
 }
