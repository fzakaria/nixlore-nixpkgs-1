From: "Lucas Hoffmann" <luc@artsoftandmore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpstan: ignore composer validate result
Date: Tue, 21 Nov 2023 10:23:23 +0000
Message-ID: <268925.patch.c95dc3ebd200@nixpkgs.nixlore.dev>
In-Reply-To: <268925@nixpkgs.nixlore.dev>
References: <268925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268925/commits/c95dc3ebd200d5bcee2df2ab02da78e7a9e3349a
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build of phpstan was broken since
46a7c4cade9d3ac19650341a5b9de31fd6bd83d8 enforced the composer
validation.
---
 pkgs/development/php-packages/phpstan/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/php-packages/phpstan/default.nix b/pkgs/development/php-packages/phpstan/default.nix
index 63b223b888c1..57b005f5caa7 100644
--- a/pkgs/development/php-packages/phpstan/default.nix
+++ b/pkgs/development/php-packages/phpstan/default.nix
@@ -12,6 +12,7 @@ php.buildComposerProject (finalAttrs: {
   };
 
   vendorHash = "sha256-hjCfrmpn2rYgApenZkHX8fXqPXukh7BVKENkvwIk8Dk=";
+  composerStrictValidation = false;
 
   meta = {
     changelog = "https://github.com/phpstan/phpstan/releases/tag/${finalAttrs.version}";
