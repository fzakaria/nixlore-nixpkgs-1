From: "Ashish Kumar" <143941235+ashish0kumar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tint: 0.1.6 -> 0.1.7
Date: Tue, 01 Jul 2025 07:25:58 +0000
Message-ID: <421407.patch.67c6bd9ca59d@nixpkgs.nixlore.dev>
In-Reply-To: <421407@nixpkgs.nixlore.dev>
References: <421407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421407/commits/67c6bd9ca59d9bf9c5056f5f042c6f586804d581
X-GitHub-Login: ashish0kumar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tint/package.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ti/tint/package.nix b/pkgs/by-name/ti/tint/package.nix
index 525070c414e4..d7689b117478 100644
--- a/pkgs/by-name/ti/tint/package.nix
+++ b/pkgs/by-name/ti/tint/package.nix
@@ -3,17 +3,18 @@
   buildGoModule,
   fetchFromGitHub,
   versionCheckHook,
+  nix-update-script,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "tint";
-  version = "0.1.6";
+  version = "0.1.7";
 
   src = fetchFromGitHub {
     owner = "ashish0kumar";
     repo = "tint";
-    tag = "v${version}";
-    hash = "sha256-TZYAcs6h4Fv0XpUqzgCcAF5cHGaVKMMCJ6MTAH6C6Jo=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Y2Jb/YF7rpEAmDVI5wEB+Sy7Ap2XxNrKQfnAogVdYSY=";
   };
 
   vendorHash = null;
@@ -21,7 +22,7 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X main.version=${version}"
+    "-X main.version=${finalAttrs.version}"
   ];
 
   doInstallCheck = true;
@@ -29,7 +30,10 @@ buildGoModule rec {
     versionCheckHook
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
+    changelog = "https://github.com/ashish0kumar/tint/releases/tag/v${finalAttrs.version}";
     description = "Command-line tool to recolor images using theme palettes";
     homepage = "https://github.com/ashish0kumar/tint";
     license = lib.licenses.mit;
@@ -37,4 +41,4 @@ buildGoModule rec {
     mainProgram = "tint";
     platforms = lib.platforms.unix;
   };
-}
+})
