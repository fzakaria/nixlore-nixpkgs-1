From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] php-packages: remove unused checkXXX options from buildPecl derivations
Date: Mon, 19 Aug 2024 21:34:13 +0000
Message-ID: <335925.patch.755c316f384e@nixpkgs.nixlore.dev>
In-Reply-To: <335925@nixpkgs.nixlore.dev>
References: <335925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335925/commits/755c316f384eb6da4e95c24472dd7466b74112ee
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildPecl overwrites the checkPhase like this:

  checkPhase = "NO_INTERACTON=yes make test";

Thus none of the checkXXX options set in nix are actually used.
---
 pkgs/development/php-packages/apcu/default.nix   | 5 -----
 pkgs/development/php-packages/xdebug/default.nix | 1 -
 2 files changed, 6 deletions(-)

diff --git a/pkgs/development/php-packages/apcu/default.nix b/pkgs/development/php-packages/apcu/default.nix
index 2e8294d0345b..8a94ed44f098 100644
--- a/pkgs/development/php-packages/apcu/default.nix
+++ b/pkgs/development/php-packages/apcu/default.nix
@@ -38,11 +38,6 @@ buildPecl {
 
   buildInputs = [ pcre2 ];
   doCheck = true;
-  checkTarget = "test";
-  checkFlagsArray = [
-    "REPORT_EXIT_STATUS=1"
-    "NO_INTERACTION=1"
-  ];
   makeFlags = [ "phpincludedir=$(dev)/include" ];
   outputs = [
     "out"
diff --git a/pkgs/development/php-packages/xdebug/default.nix b/pkgs/development/php-packages/xdebug/default.nix
index 83e6950b0fe7..84ac38f6c4b8 100644
--- a/pkgs/development/php-packages/xdebug/default.nix
+++ b/pkgs/development/php-packages/xdebug/default.nix
@@ -20,7 +20,6 @@ buildPecl {
   };
 
   doCheck = true;
-  checkTarget = "test";
 
   zendExtension = true;
 
