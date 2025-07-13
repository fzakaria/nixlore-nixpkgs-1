From: "Quentin Smith" <quentin@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] openafs: Move CellServDB to an attribute on `pkgs.openafs`
Date: Sun, 13 Jul 2025 06:34:47 +0000
Message-ID: <424753.patch.7e02909c992e@nixpkgs.nixlore.dev>
In-Reply-To: <424753@nixpkgs.nixlore.dev>
References: <424753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424753/commits/7e02909c992e345d8d26a38a74784f6b1b7a0410
X-GitHub-Login: quentinmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows it to be used outside NixOS.
---
 .../network-filesystems/openafs/client.nix    |  6 ++---
 pkgs/servers/openafs/1.8/default.nix          |  3 +++
 pkgs/servers/openafs/cellservdb.nix           | 23 +++++++++++++++++++
 3 files changed, 28 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/servers/openafs/cellservdb.nix

diff --git a/nixos/modules/services/network-filesystems/openafs/client.nix b/nixos/modules/services/network-filesystems/openafs/client.nix
index 602019723603..9b61d44a0f11 100644
--- a/nixos/modules/services/network-filesystems/openafs/client.nix
+++ b/nixos/modules/services/network-filesystems/openafs/client.nix
@@ -74,10 +74,8 @@ in
       };
 
       globalCellServDBFile = mkOption {
-        default = pkgs.fetchurl {
-          url = "http://dl.central.org/dl/cellservdb/CellServDB.2023-10-31";
-          sha256 = "sha256-fuVHhTJI5FNwObBkAoTMZvZwVY4YEMTJX8fLpOVkQsU=";
-        };
+        default = pkgs.openafs.cellservdb;
+        defaultText = literalExpression "pkgs.openafs.cellservdb";
         type = types.nullOr types.pathInStore;
         description = ''
           Global CellServDB file to be deployed. Set to `null` to only deploy the
diff --git a/pkgs/servers/openafs/1.8/default.nix b/pkgs/servers/openafs/1.8/default.nix
index 0eddcefa4382..c42153725736 100644
--- a/pkgs/servers/openafs/1.8/default.nix
+++ b/pkgs/servers/openafs/1.8/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  callPackage,
   stdenv,
   buildPackages,
   fetchurl,
@@ -143,6 +144,8 @@ stdenv.mkDerivation {
     done
   '';
 
+  passthru.cellservdb = callPackage ../cellservdb.nix { };
+
   meta = {
     outputsToInstall = [
       "out"
diff --git a/pkgs/servers/openafs/cellservdb.nix b/pkgs/servers/openafs/cellservdb.nix
new file mode 100644
index 000000000000..165a7e76d5c5
--- /dev/null
+++ b/pkgs/servers/openafs/cellservdb.nix
@@ -0,0 +1,23 @@
+{
+  fetchurl,
+  lib,
+}:
+let
+  version = "2023-10-31";
+in
+fetchurl {
+  pname = "cellservdb";
+  inherit version;
+  url = "http://dl.central.org/dl/cellservdb/CellServDB.${version}";
+  hash = "sha256-fuVHhTJI5FNwObBkAoTMZvZwVY4YEMTJX8fLpOVkQsU=";
+
+  meta = {
+    description = "GRAND.CENTRAL.ORG Public CellServDB";
+    homepage = "https://grand.central.org/csdb.html";
+    maintainers = [
+      lib.maintainers.quentin
+    ];
+    # As a database, CellServDB is not copywritten.
+    license = lib.licenses.publicDomain;
+  };
+}
