From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] php.packages.box: add versionCheckHook
Date: Mon, 27 Jan 2025 16:14:38 +0000
Message-ID: <377342.patch.6187eb2a5619@nixpkgs.nixlore.dev>
In-Reply-To: <377342@nixpkgs.nixlore.dev>
References: <377342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377342/commits/6187eb2a5619c518befa0cbe3dc9d3663996b021
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/box/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/php-packages/box/default.nix b/pkgs/development/php-packages/box/default.nix
index 3705c654c77e..00f9aa271c2c 100644
--- a/pkgs/development/php-packages/box/default.nix
+++ b/pkgs/development/php-packages/box/default.nix
@@ -2,6 +2,7 @@
   lib,
   php82,
   fetchFromGitHub,
+  versionCheckHook,
 }:
 
 php82.buildComposerProject2 (finalAttrs: {
@@ -17,6 +18,9 @@ php82.buildComposerProject2 (finalAttrs: {
 
   vendorHash = "sha256-TAubvl+rsdQdqKz+lRg1oX/ENuRyHoJQVmL1ELz24fg=";
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     changelog = "https://github.com/box-project/box/releases/tag/${finalAttrs.version}";
     description = "Application for building and managing Phars";
