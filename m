From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] apko: add updateScript
Date: Sat, 12 Dec 2026 11:45:44 +0000
Message-ID: <601279.patch.0c71ac1148ee@nixpkgs.nixlore.dev>
In-Reply-To: <601279@nixpkgs.nixlore.dev>
References: <601279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601279/commits/0c71ac1148ee1e7a1b85c718fcb322c7a7b282cf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit 10627ad7f4368dbb0d5c161ae32fa7584de480cc)
---
 pkgs/by-name/ap/apko/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ap/apko/package.nix b/pkgs/by-name/ap/apko/package.nix
index 39dea30d824f..19aceca0fe90 100644
--- a/pkgs/by-name/ap/apko/package.nix
+++ b/pkgs/by-name/ap/apko/package.nix
@@ -7,6 +7,7 @@
   installShellFiles,
   versionCheckHook,
   buildPackages,
+  nix-update-script,
 }:
 
 buildGoModule (finalAttrs: {
@@ -112,6 +113,8 @@ buildGoModule (finalAttrs: {
   doInstallCheck = true;
   versionCheckProgramArg = "version";
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://apko.dev/";
     changelog = "https://github.com/chainguard-dev/apko/releases/tag/v${finalAttrs.version}";
