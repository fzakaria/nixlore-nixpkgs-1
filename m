From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] balena-cli: fix build by using an older nodejs
Date: Wed, 08 Jan 2025 10:25:06 +0000
Message-ID: <372092.patch.29df10abb701@nixpkgs.nixlore.dev>
In-Reply-To: <372092@nixpkgs.nixlore.dev>
References: <372092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372092/commits/29df10abb701caf75ada5c62fdc072efe568f971
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/balena-cli/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/balena-cli/package.nix b/pkgs/by-name/ba/balena-cli/package.nix
index ad80b72e316e..c0f09bfa5041 100644
--- a/pkgs/by-name/ba/balena-cli/package.nix
+++ b/pkgs/by-name/ba/balena-cli/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildNpmPackage,
   fetchFromGitHub,
+  nodejs_20,
   versionCheckHook,
   node-gyp,
   python3,
@@ -11,7 +12,15 @@
   apple-sdk_12,
 }:
 
-buildNpmPackage rec {
+let
+  buildNpmPackage' = buildNpmPackage.override {
+    nodejs = nodejs_20;
+  };
+  node-gyp' = node-gyp.override {
+    nodejs = nodejs_20;
+  };
+in
+buildNpmPackage' rec {
   pname = "balena-cli";
   version = "20.1.2";
 
@@ -31,7 +40,7 @@ buildNpmPackage rec {
 
   nativeBuildInputs =
     [
-      node-gyp
+      node-gyp'
       python3
       versionCheckHook
     ]
