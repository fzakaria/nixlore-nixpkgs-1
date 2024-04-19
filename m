From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/php: add more `passthru` attributes
Date: Fri, 19 Apr 2024 10:58:39 +0000
Message-ID: <305256.rc1572198461@nixpkgs.nixlore.dev>
In-Reply-To: <305256.rc1572193134@nixpkgs.nixlore.dev>
References: <305256@nixpkgs.nixlore.dev> <305256.rc1572193134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305256#discussion_r1572198461
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/build-composer-project.nix b/pkgs/build-support/php/build-composer-project.nix
> @@ -66,13 +66,18 @@ let
> [...]
>          composerLock = previousAttrs.composerLock or null;
>          composerNoDev = previousAttrs.composerNoDev or true;
>          composerNoPlugins = previousAttrs.composerNoPlugins or true;
>          composerNoScripts = previousAttrs.composerNoScripts or true;
>          composerStrictValidation = previousAttrs.composerStrictValidation or true;
>        };
>  
> +      passthru = (previousAttrs.passthru or {}) // {

Maybe something like the following (untested):

```patch
--- a/pkgs/build-support/php/build-composer-project.nix
+++ b/pkgs/build-support/php/build-composer-project.nix
@@ -4,8 +4,10 @@ let
   buildComposerProjectOverride = finalAttrs: previousAttrs:
 
     let
-      phpDrv = finalAttrs.php or php;
-      composer = finalAttrs.composer or phpDrv.packages.composer;
+      initialArgs = {
+        inherit php;
+      };
+      composer = finalAttrs.composer or finalAttrs.php.composer;
       composer-local-repo-plugin = callPackage ./pkgs/composer-local-repo-plugin.nix { };
     in
     {
@@ -18,12 +20,12 @@ let
       nativeBuildInputs = (previousAttrs.nativeBuildInputs or [ ]) ++ [
         composer
         composer-local-repo-plugin
-        phpDrv
-        phpDrv.composerHooks.composerInstallHook
+        finalAttrs.php
+        finalAttrs.php.composerHooks.composerInstallHook
       ];
 
       buildInputs = (previousAttrs.buildInputs or [ ]) ++ [
-        phpDrv
+        finalAttrs.php
       ];
 
       patches = previousAttrs.patches or [ ];
@@ -62,7 +64,7 @@ let
         runHook postInstallCheck
       '';
 
-      composerRepository = phpDrv.mkComposerRepository {
+      composerRepository = finalAttrs.php.mkComposerRepository {
         inherit composer composer-local-repo-plugin;
         inherit (finalAttrs) patches pname src vendorHash version;
 
@@ -82,4 +84,4 @@ let
       };
     };
 in
-args: (stdenvNoCC.mkDerivation args).overrideAttrs buildComposerProjectOverride
+args: (stdenvNoCC.mkDerivation (initialArgs // args)).overrideAttrs buildComposerProjectOverride
```
