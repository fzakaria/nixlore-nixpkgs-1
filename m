From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] copilot-language-server: fix dynamically linked error in copilot-language-server derivation
Date: Sun, 23 Mar 2025 12:49:13 +0000
Message-ID: <391748.c2746194788@nixpkgs.nixlore.dev>
In-Reply-To: <391748@nixpkgs.nixlore.dev>
References: <391748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391748#issuecomment-2746194788
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the diff to fix everything. Please make it in 2 commits as I updated the version too.

```diff
diff --git a/pkgs/by-name/co/copilot-language-server/package.nix b/pkgs/by-name/co/copilot-language-server/package.nix
index da30bc7e2f..8ee4136f07 100644
--- a/pkgs/by-name/co/copilot-language-server/package.nix
+++ b/pkgs/by-name/co/copilot-language-server/package.nix
@@ -4,7 +4,6 @@
   fetchzip,
   autoPatchelfHook,
   nix-update-script,
-  versionCheckHook,
 }:
 
 let
@@ -28,25 +27,21 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "copilot-language-server";
-  version = "1.280.0";
+  version = "1.290.0";
 
   src = fetchzip {
     url = "https://github.com/github/copilot-language-server-release/releases/download/${finalAttrs.version}/copilot-language-server-native-${finalAttrs.version}.zip";
-    hash = "sha256-s47WaWH0ov/UazQCOFBUAO6ZYgCmCpQ1o79KjAVJFh4=";
+    hash = "sha256-ELOSeb3Z7AI8pjDhtUIRoaf+4UXjXKEu/OJ2CLQno6A=";
     stripRoot = false;
   };
 
-  npmDepsHash = "sha256-PLX/mN7xu8gMh2BkkyTncP3+rJ3nBmX+pHxl0ONXbe4=";
-
   nativeBuildInputs = [
     autoPatchelfHook
-    versionCheckHook
   ];
+
   buildInputs = [ stdenv.cc.cc.lib ];
 
-  doCheck = true;
-  checkFlags = "--version";
-  versionExe = "./${os}-${arch}/copilot-language-server";
+  dontStrip = true;
 
   installPhase = ''
     runHook preInstall
@@ -56,8 +51,6 @@
     runHook postInstall
   '';
 
-  dontStrip = true;
-
   passthru.updateScript = nix-update-script { };
 
   meta = {
```
