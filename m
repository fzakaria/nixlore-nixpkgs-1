From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cue: internalize writeCueValidator via passthru
Date: Thu, 28 Mar 2024 13:59:09 +0000
Message-ID: <299764.patch.90d9ce0e26a3@nixpkgs.nixlore.dev>
In-Reply-To: <299764@nixpkgs.nixlore.dev>
References: <299764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299764/commits/90d9ce0e26a39d72be0789fb01d788abc41f7071
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A small step to by-name migration.
---
 pkgs/development/tools/cue/default.nix | 12 +++++++++---
 pkgs/top-level/all-packages.nix        |  2 +-
 2 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/cue/default.nix b/pkgs/development/tools/cue/default.nix
index ee9af03bb888..fd82fc9df869 100644
--- a/pkgs/development/tools/cue/default.nix
+++ b/pkgs/development/tools/cue/default.nix
@@ -4,6 +4,7 @@
 , installShellFiles
 , testers
 , cue
+, callPackage
 }:
 
 buildGoModule rec {
@@ -38,9 +39,14 @@ buildGoModule rec {
     $out/bin/cue eval - <<<'a: "all good"' > /dev/null
   '';
 
-  passthru.tests.version = testers.testVersion {
-    package = cue;
-    command = "cue version";
+  passthru = {
+    writeCueValidator = callPackage ./validator.nix { };
+    tests = {
+      version = testers.testVersion {
+        package = cue;
+        command = "cue version";
+      };
+    };
   };
 
   meta = with lib;  {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 039950c8bc9e..fa0a34e2ab76 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3680,7 +3680,7 @@ with pkgs;
 
   cue = callPackage ../development/tools/cue { };
 
-  writeCueValidator = callPackage ../development/tools/cue/validator.nix { };
+  inherit (cue) writeCueValidator;
 
   cuelsp = callPackage ../development/tools/cuelsp { };
 
