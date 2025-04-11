From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gofumpt: use finalAttrs, versionCheckHook
Date: Fri, 11 Apr 2025 10:56:03 +0000
Message-ID: <397908.patch.d8e9ce040227@nixpkgs.nixlore.dev>
In-Reply-To: <397908@nixpkgs.nixlore.dev>
References: <397908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397908/commits/d8e9ce040227cc5d43ae501f34fb608a80b3c13d
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/go/gofumpt/package.nix | 32 +++++++++++++----------------
 1 file changed, 14 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/go/gofumpt/package.nix b/pkgs/by-name/go/gofumpt/package.nix
index 7d9248cf9d73..13f35f5982b8 100644
--- a/pkgs/by-name/go/gofumpt/package.nix
+++ b/pkgs/by-name/go/gofumpt/package.nix
@@ -3,18 +3,17 @@
   buildGoModule,
   fetchFromGitHub,
   nix-update-script,
-  testers,
-  gofumpt,
+  versionCheckHook,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "gofumpt";
   version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "mvdan";
-    repo = pname;
-    rev = "v${version}";
+    repo = "gofumpt";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-37wYYB0k8mhQq30y1oo77qW3bIqqN/K/NG1RgxK6dyI=";
   };
 
@@ -24,7 +23,7 @@ buildGoModule rec {
 
   ldflags = [
     "-s"
-    "-X main.version=v${version}"
+    "-X main.version=v${finalAttrs.version}"
   ];
 
   checkFlags = [
@@ -32,23 +31,20 @@ buildGoModule rec {
     "-skip=^TestScript/diagnose$"
   ];
 
-  passthru = {
-    updateScript = nix-update-script { };
-    tests.version = testers.testVersion {
-      package = gofumpt;
-      version = "v${version}";
-    };
-  };
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
 
-  meta = with lib; {
+  meta = {
     description = "Stricter gofmt";
     homepage = "https://github.com/mvdan/gofumpt";
-    changelog = "https://github.com/mvdan/gofumpt/releases/tag/v${version}";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [
+    changelog = "https://github.com/mvdan/gofumpt/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
       rvolosatovs
       katexochen
     ];
     mainProgram = "gofumpt";
   };
-}
+})
