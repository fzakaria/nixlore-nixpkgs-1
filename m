From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] pkgs/top-level/release-attrpaths-superset.nix: add enableWarnings?true parameter
Date: Thu, 30 Nov 2023 04:13:54 +0000
Message-ID: <271101.patch.ea10f688f613@nixpkgs.nixlore.dev>
In-Reply-To: <271101@nixpkgs.nixlore.dev>
References: <271101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271101/commits/ea10f688f6131d3e210b447a892d77dee84c193c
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
