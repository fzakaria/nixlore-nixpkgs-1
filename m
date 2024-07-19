From: "lelgenio" <lelgenio@lelgenio.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] codefresh: use yarnInstallHook
Date: Fri, 19 Jul 2024 23:26:23 +0000
Message-ID: <328544.patch.645bec21e0c1@nixpkgs.nixlore.dev>
In-Reply-To: <328544@nixpkgs.nixlore.dev>
References: <328544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328544/commits/645bec21e0c17c43b03dcf59d329183d250530ef
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codefresh/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/codefresh/package.nix b/pkgs/by-name/co/codefresh/package.nix
index 36792f48dfaa..fc6829cba2c3 100644
--- a/pkgs/by-name/co/codefresh/package.nix
+++ b/pkgs/by-name/co/codefresh/package.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, fetchYarnDeps, yarnConfigHook, npmHooks, nodejs, testers }:
+{ lib, stdenv, fetchFromGitHub, fetchYarnDeps, yarnConfigHook, yarnInstallHook, nodejs, testers }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "codefresh";
@@ -17,11 +17,9 @@ stdenv.mkDerivation (finalAttrs: {
   };
   nativeBuildInputs = [
     yarnConfigHook
-    npmHooks.npmInstallHook
+    yarnInstallHook
     nodejs
   ];
-  # Tries to fetch stuff from the internet
-  dontNpmPrune = true;
 
   passthru.tests.version = testers.testVersion {
     package = finalAttrs.finalPackage;
