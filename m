From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jq: use testers.testVersion instead of versionCheckHook
Date: Thu, 05 Jun 2025 04:59:09 +0000
Message-ID: <414140.patch.c3ffb4899181@nixpkgs.nixlore.dev>
In-Reply-To: <414140@nixpkgs.nixlore.dev>
References: <414140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414140/commits/c3ffb4899181c2da441ca29c02ae837e1bb2a230
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version of `env` that's in the bootstrap -- and used here -- doesn't support `--argv0=`.
---
 pkgs/by-name/jq/jq/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/jq/jq/package.nix b/pkgs/by-name/jq/jq/package.nix
index 04502ba35709..074e24725fc6 100644
--- a/pkgs/by-name/jq/jq/package.nix
+++ b/pkgs/by-name/jq/jq/package.nix
@@ -8,8 +8,8 @@
   onigurumaSupport ? true,
   oniguruma,
   tzdata,
-  versionCheckHook,
   nix-update-script,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -85,7 +85,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   doInstallCheck = true;
   installCheckTarget = "check";
-  nativeInstallCheckInputs = [ versionCheckHook ];
 
   preInstallCheck = ''
     substituteInPlace tests/shtest \
@@ -98,6 +97,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     inherit onigurumaSupport;
+    tests.version = testers.testVersion {
+      package = lib.getBin finalAttrs.finalPackage;
+      command = "jq --version";
+    };
+
     updateScript = nix-update-script {
       extraArgs = [
         "--version-regex"
