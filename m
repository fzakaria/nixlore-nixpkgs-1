From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/26] pkgs/top-level/release-attrpaths-superset.nix: add enableWarnings?true parameter
Date: Thu, 23 Nov 2023 09:36:03 +0000
Message-ID: <269403.patch.81f83f1cf4d9@nixpkgs.nixlore.dev>
In-Reply-To: <269403@nixpkgs.nixlore.dev>
References: <269403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269403/commits/81f83f1cf4d9084f4851e9d051d184e493e9e52a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-attrpaths-superset.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/release-attrpaths-superset.nix b/pkgs/top-level/release-attrpaths-superset.nix
index 888fa738c264..a3b58be0287e 100644
--- a/pkgs/top-level/release-attrpaths-superset.nix
+++ b/pkgs/top-level/release-attrpaths-superset.nix
@@ -23,6 +23,7 @@
 #
 { lib ? import (path + "/lib")
 , trace ? false
+, enableWarnings ? true
 , path ? ./../..
 }:
 let
@@ -142,9 +143,11 @@ let
       tried = builtins.tryEval seq;
 
       result =
-        if !tried.success
+        if tried.success
+        then tried.value
+        else if enableWarnings
         then lib.warn "tryEval failed at: ${lib.concatStringsSep "." path}" []
-        else tried.value;
+        else [];
     in
       if !trace
       then result
