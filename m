From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/26] pkgs/top-level/release-attrpaths-superset.nix: pass through checkMeta
Date: Thu, 23 Nov 2023 09:36:05 +0000
Message-ID: <269403.patch.46123dbc6514@nixpkgs.nixlore.dev>
In-Reply-To: <269403@nixpkgs.nixlore.dev>
References: <269403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269403/commits/46123dbc65147cf655c52d9488fd71f7bccf42be
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-attrpaths-superset.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/release-attrpaths-superset.nix b/pkgs/top-level/release-attrpaths-superset.nix
index de122a50353f..2a365aff3f05 100644
--- a/pkgs/top-level/release-attrpaths-superset.nix
+++ b/pkgs/top-level/release-attrpaths-superset.nix
@@ -24,6 +24,7 @@
 { lib ? import (path + "/lib")
 , trace ? false
 , enableWarnings ? true
+, checkMeta ? true
 , path ? ./../..
 }:
 let
@@ -154,7 +155,7 @@ let
       else lib.trace "** ${lib.concatStringsSep "." path}" result;
 
   unfiltered = import ./release-outpaths.nix {
-    checkMeta = false;
+    inherit checkMeta;
     attrNamesOnly = true;
     inherit path;
   };
