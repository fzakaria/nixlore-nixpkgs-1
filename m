From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] build-support/php: let the `mkComposerRepository` be overridable
Date: Thu, 02 May 2024 20:18:48 +0000
Message-ID: <308608.patch.880bbde30785@nixpkgs.nixlore.dev>
In-Reply-To: <308608@nixpkgs.nixlore.dev>
References: <308608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308608/commits/880bbde3078513674f5635139f34b779b9d711a3
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TODO: Is it the best way to do that?
---
 pkgs/build-support/php/build-composer-project.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/php/build-composer-project.nix b/pkgs/build-support/php/build-composer-project.nix
index 80c63bcde71b..671c059dcf39 100644
--- a/pkgs/build-support/php/build-composer-project.nix
+++ b/pkgs/build-support/php/build-composer-project.nix
@@ -62,7 +62,7 @@ let
         runHook postInstallCheck
       '';
 
-      composerRepository = phpDrv.mkComposerRepository {
+      composerRepository = phpDrv.mkComposerRepository ({
         inherit composer composer-local-repo-plugin;
         inherit (finalAttrs) patches pname src vendorHash version;
 
@@ -71,7 +71,7 @@ let
         composerNoPlugins = previousAttrs.composerNoPlugins or true;
         composerNoScripts = previousAttrs.composerNoScripts or true;
         composerStrictValidation = previousAttrs.composerStrictValidation or true;
-      };
+      } // (previousAttrs.composerRepository or {}));
 
       COMPOSER_CACHE_DIR="/dev/null";
       COMPOSER_DISABLE_NETWORK="1";
