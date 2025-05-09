From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mirrorbits: set and check package version
Date: Fri, 09 May 2025 00:40:43 +0000
Message-ID: <405424.patch.1a5ed277c24f@nixpkgs.nixlore.dev>
In-Reply-To: <405424@nixpkgs.nixlore.dev>
References: <405424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405424/commits/1a5ed277c24f1e8859096eb033685cf867ffa497
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mirrorbits/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/mi/mirrorbits/package.nix b/pkgs/by-name/mi/mirrorbits/package.nix
index a542f022655f..384ee2c1ca51 100644
--- a/pkgs/by-name/mi/mirrorbits/package.nix
+++ b/pkgs/by-name/mi/mirrorbits/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  versionCheckHook,
   buildGoModule,
   fetchFromGitHub,
   pkg-config,
@@ -36,8 +37,13 @@ buildGoModule (finalAttrs: {
   ldflags = [
     "-s"
     "-w"
+    "-X github.com/etix/mirrorbits/core.VERSION=${finalAttrs.version}"
   ];
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+
   meta = {
     description = "Geographical download redirector for distributing files efficiently across a set of mirrors";
     homepage = "https://github.com/etix/mirrorbits";
