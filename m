From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copilot-language-server: add fhs version
Date: Thu, 27 Mar 2025 13:50:11 +0000
Message-ID: <393260.rc2016707031@nixpkgs.nixlore.dev>
In-Reply-To: <393260.rc2016510586@nixpkgs.nixlore.dev>
References: <393260@nixpkgs.nixlore.dev> <393260.rc2016510586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393260#discussion_r2016707031
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/copilot-language-server/package.nix b/pkgs/by-name/co/copilot-language-server/package.nix
> @@ -36,18 +52,24 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      stripRoot = false;
>    };
>  
> -  npmDepsHash = "sha256-PLX/mN7xu8gMh2BkkyTncP3+rJ3nBmX+pHxl0ONXbe4=";
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +

Fair enough, let's remove it.

Here's a diff that will help you:

```diff
diff --git a/pkgs/by-name/co/copilot-language-server/package.nix b/pkgs/by-name/co/copilot-language-server/package.nix
index 45ee211ff2..0fb1630a4b 100644
--- a/pkgs/by-name/co/copilot-language-server/package.nix
+++ b/pkgs/by-name/co/copilot-language-server/package.nix
@@ -4,7 +4,6 @@
   buildFHSEnv,
   fetchzip,
   nix-update-script,
-  versionCheckHook,
 }:
 
 let
@@ -31,7 +30,8 @@
   fhs =
     { copilot-language-server }:
     buildFHSEnv {
-      name = executableName;
+      name = "${copilot-language-server.pname}-fhs-${copilot-language-server.version}";
+
       targetPkgs = pkgs: [ pkgs.stdenv.cc.cc.lib ];
       runScript = "${copilot-language-server}/bin/${executableName}";
 
@@ -55,18 +55,11 @@
   installPhase = ''
     runHook preInstall
 
-    install -Dt "$out"/bin "${os}-${arch}"/${executableName}
+    install "${os}-${arch}/${executableName}" -Dm755 -t "$out"/bin 
 
     runHook postInstall
   '';
 
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
-  versionCheckProgram = "${placeholder "out"}/bin/${executableName}";
-  versionCheckProgramArg = [ "--version" ];
-  doInstallCheck = true;
-
   dontStrip = true;
 
   passthru = {
```
