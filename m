From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.txtai: use pkgs.sqlite-vec via sqlite-vec-c
Date: Fri, 27 Jun 2025 01:27:07 +0000
Message-ID: <420393.patch.d29355f82e5f@nixpkgs.nixlore.dev>
In-Reply-To: <420393@nixpkgs.nixlore.dev>
References: <420393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420393/commits/d29355f82e5fdff26ed0e98a5969b608b7a86688
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sqlite-vec/default.nix | 5 ++++-
 pkgs/development/python-modules/txtai/default.nix      | 4 ++--
 pkgs/top-level/python-packages.nix                     | 2 +-
 3 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/sqlite-vec/default.nix b/pkgs/development/python-modules/sqlite-vec/default.nix
index 09fcf06304af..7a389f10d40f 100644
--- a/pkgs/development/python-modules/sqlite-vec/default.nix
+++ b/pkgs/development/python-modules/sqlite-vec/default.nix
@@ -80,6 +80,9 @@ buildPythonPackage rec {
   meta = sqlite-vec-c.meta // {
     description = "Python bindings for sqlite-vec";
     maintainers = [ lib.maintainers.sarahec ];
-    badPlatforms = [ "x86_64-darwin" ];
+    badPlatforms = [
+      # segfaults during test
+      "x86_64-darwin"
+    ];
   };
 }
diff --git a/pkgs/development/python-modules/txtai/default.nix b/pkgs/development/python-modules/txtai/default.nix
index c2e51878a79a..888124f28ecb 100644
--- a/pkgs/development/python-modules/txtai/default.nix
+++ b/pkgs/development/python-modules/txtai/default.nix
@@ -24,7 +24,7 @@
   hnswlib,
   pgvector,
   sqlalchemy,
-  sqlite-vec,
+  sqlite-vec-c,
   # api
   aiohttp,
   fastapi,
@@ -103,7 +103,7 @@ let
     hnswlib
     pgvector
     sqlalchemy
-    sqlite-vec
+    sqlite-vec-c
   ];
   api = [
     aiohttp
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c3b0a3daf68e..1f6bf1ba40d4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18312,7 +18312,7 @@ self: super: with self; {
 
   txrequests = callPackage ../development/python-modules/txrequests { };
 
-  txtai = callPackage ../development/python-modules/txtai { };
+  txtai = callPackage ../development/python-modules/txtai { sqlite-vec-c = pkgs.sqlite-vec; };
 
   txtorcon = callPackage ../development/python-modules/txtorcon { };
 
