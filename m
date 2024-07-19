From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsx2-bin: added passthru.updateScript
Date: Fri, 19 Jul 2024 17:46:12 +0000
Message-ID: <326590.rc1684708244@nixpkgs.nixlore.dev>
In-Reply-To: <326590.patch.89f29219567e@nixpkgs.nixlore.dev>
References: <326590@nixpkgs.nixlore.dev> <326590.patch.89f29219567e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326590#discussion_r1684708244
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pc/pcsx2-bin/package.nix b/pkgs/by-name/pc/pcsx2-bin/package.nix
> @@ -32,16 +32,22 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      runHook postInstall
>    '';
>  
> +  passthru = {
> +    updateScript = ./update.sh;

There seems to be no reason to use a custom script

`updateScript = nix-update-script { };`

`nix-update pcsx2-bin` applies



```diff
diff --git a/pkgs/by-name/pc/pcsx2-bin/package.nix b/pkgs/by-name/pc/pcsx2-bin/package.nix
index a3c868de23bf..80a26e063c1a 100644
--- a/pkgs/by-name/pc/pcsx2-bin/package.nix
+++ b/pkgs/by-name/pc/pcsx2-bin/package.nix
@@ -9,11 +9,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "pcsx2";
-  version = "1.7.5919";
+  version = "2.1.17";
 
   src = fetchurl {
     url = "https://github.com/PCSX2/pcsx2/releases/download/v${finalAttrs.version}/pcsx2-v${finalAttrs.version}-macos-Qt.tar.xz";
-    hash = "sha256-NYgHsYXoIhI2pxqqiMgz5sKBAezEFf4AfEfu5S3diMg=";
+    hash = "sha256-WuxvMcGuCyTAc99JkUjG0qcV7SXWy9fmaZR0+8iGepQ=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
```
