From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ember-language-server: init at 2.30.5
Date: Sat, 15 Feb 2025 13:41:00 +0000
Message-ID: <382209.c2660930378@nixpkgs.nixlore.dev>
In-Reply-To: <382209@nixpkgs.nixlore.dev>
References: <382209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382209#issuecomment-2660930378
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some suggestions:
```diff
diff --git a/pkgs/by-name/em/ember-language-server/package.nix b/pkgs/by-name/em/ember-language-server/package.nix
index e6306e56ec2a..9863dbfbbff1 100644
--- a/pkgs/by-name/em/ember-language-server/package.nix
+++ b/pkgs/by-name/em/ember-language-server/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  mkYarnPackage,
   fetchFromGitHub,
   fetchYarnDeps,
   nodejs,
@@ -10,19 +9,19 @@
   yarnBuildHook,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ember-language-server";
   version = "2.30.5";
 
   src = fetchFromGitHub {
     owner = "ember-tooling";
-    repo = pname;
-    tag = "v${version}";
+    repo = "ember-language-server";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-/6j71pBmZor7C1u9BkptwwQonh6ZWoLmMDCMOGCpMik=";
   };
 
   yarnOfflineCache = fetchYarnDeps {
-    yarnLock = src + "/yarn.lock";
+    yarnLock = "${finalAttrs.src}/yarn.lock";
     hash = "sha256-vWCG+FDf6XTNrgqOQGMnE6xNZ5A8PU5DA+FcTLLurIg=";
   };
 
@@ -40,11 +39,12 @@ stdenv.mkDerivation rec {
     ln -s $out/bin/@ember-tooling/ember-language-server $out/bin/ember-language-server
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Language Server Protocol implementation for Ember.js projects";
     homepage = "https://github.com/ember-tooling/ember-language-server";
-    license = licenses.mit;
-    maintainers = with maintainers; [ ThaoTranLePhuong ];
+    changelog = "https://github.com/ember-tooling/ember-language-server/blob/master/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ThaoTranLePhuong ];
     mainProgram = "ember-language-server";
   };
-}
+})
```
