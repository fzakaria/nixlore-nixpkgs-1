From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] n98-magerun: upgrade script limit to 2.x tags
Date: Fri, 10 Jan 2025 11:13:57 +0000
Message-ID: <372624.patch.5a681f2e92b0@nixpkgs.nixlore.dev>
In-Reply-To: <372624@nixpkgs.nixlore.dev>
References: <372624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372624/commits/5a681f2e92b02716c9d4fc4bebefc5f7a35e2cb0
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prevent upgrade script from attempting to use 1.x tag.
This package isn't actively maintained, so we shouldn't expect v3.
---
 pkgs/by-name/n9/n98-magerun/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/n9/n98-magerun/package.nix b/pkgs/by-name/n9/n98-magerun/package.nix
index 2aadbf8a837b..c7012f32b1eb 100644
--- a/pkgs/by-name/n9/n98-magerun/package.nix
+++ b/pkgs/by-name/n9/n98-magerun/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitHub,
   php81,
+  nix-update-script,
 }:
 
 php81.buildComposerProject (finalAttrs: {
@@ -17,6 +18,14 @@ php81.buildComposerProject (finalAttrs: {
 
   vendorHash = "sha256-n608AY6AQdVuN3hfVQk02vJQ6hl/0+4LVBOsBL5o3+8=";
 
+  passthru.updateScript = nix-update-script {
+    # Excludes 1.x versions from the Github tags list
+    extraArgs = [
+      "--version-regex"
+      "^(2\\.(.*))"
+    ];
+  };
+
   meta = {
     changelog = "https://magerun.net/category/magerun/";
     description = "Swiss army knife for Magento1/OpenMage developers";
