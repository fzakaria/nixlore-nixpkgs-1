From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] php.packages.php-parallel-lint: add versionCheckHook
Date: Wed, 29 Jan 2025 11:18:52 +0000
Message-ID: <377731.patch.54358da9cd57@nixpkgs.nixlore.dev>
In-Reply-To: <377731@nixpkgs.nixlore.dev>
References: <377731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377731/commits/54358da9cd57fb05dc1bb8021c0f0b8bda4d00b5
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/php-parallel-lint/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/php-packages/php-parallel-lint/default.nix b/pkgs/development/php-packages/php-parallel-lint/default.nix
index fde2301ee6bd..4e79ec0a30e3 100644
--- a/pkgs/development/php-packages/php-parallel-lint/default.nix
+++ b/pkgs/development/php-packages/php-parallel-lint/default.nix
@@ -2,6 +2,7 @@
   fetchFromGitHub,
   lib,
   php,
+  versionCheckHook,
 }:
 
 php.buildComposerProject2 (finalAttrs: {
@@ -18,6 +19,10 @@ php.buildComposerProject2 (finalAttrs: {
   composerLock = ./composer.lock;
   vendorHash = "sha256-ySdLlqlGKZ6LgmAOBMkBNoCAqWrgMwE/Cj6ZEPEsCko=";
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";
+
   meta = {
     description = "Tool to check syntax of PHP files faster than serial check with fancier output";
     homepage = "https://github.com/php-parallel-lint/PHP-Parallel-Lint";
