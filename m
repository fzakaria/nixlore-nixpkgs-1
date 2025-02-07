From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloudPackages.hmr_enabler: switch to buildComposerProject2
Date: Fri, 07 Feb 2025 15:26:54 +0000
Message-ID: <380114.patch.553dcda0fd49@nixpkgs.nixlore.dev>
In-Reply-To: <380114@nixpkgs.nixlore.dev>
References: <380114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380114/commits/553dcda0fd492b6389418e8a94cc68431ea20983
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nextcloud/packages/apps/hmr_enabler.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/packages/apps/hmr_enabler.nix b/pkgs/servers/nextcloud/packages/apps/hmr_enabler.nix
index 0249ad1e3ad9..5dac30fa2d62 100644
--- a/pkgs/servers/nextcloud/packages/apps/hmr_enabler.nix
+++ b/pkgs/servers/nextcloud/packages/apps/hmr_enabler.nix
@@ -4,7 +4,7 @@
   lib,
 }:
 
-php.buildComposerProject (finalAttrs: {
+php.buildComposerProject2 (finalAttrs: {
   pname = "hmr_enabler";
   # composer doesn't support our unstable version format
   # version = "0-unstable-2024-08-24";
@@ -19,7 +19,7 @@ php.buildComposerProject (finalAttrs: {
 
   composerNoDev = false;
 
-  vendorHash = "sha256-ZuEEcFT+q49CCooEwdiu2Co345s0ZCC7jeEksi6A99A=";
+  vendorHash = "sha256-H+yxviMYc6AuerhYtcHRluRWdS1mmqcSMlN2Q24G1m8=";
 
   postInstall = ''
     chmod -R u+w $out/share
