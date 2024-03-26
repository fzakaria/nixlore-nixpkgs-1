From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itsycal: init at 0.15.3
Date: Tue, 26 Mar 2024 22:05:21 +0000
Message-ID: <299294.rc1540165022@nixpkgs.nixlore.dev>
In-Reply-To: <299294.rc1540153347@nixpkgs.nixlore.dev>
References: <299294@nixpkgs.nixlore.dev> <299294.rc1540153347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299294#discussion_r1540165022
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/itsycal/default.nix b/pkgs/os-specific/darwin/itsycal/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +, unzip
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "itsycal";
> +  version = "0.15.3";
> +
> +  src = fetchurl {

On a second note maybe not... `fetchzip` is getting different hash and it seems like it's not downloading stuff properly either?

```console
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/ryja8i37q8kci47blxdcmjr6sm51lr9k-source
source root is .
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
no Makefile or custom buildPhase, doing nothing
@nix { "action": "setPhase", "phase": "installPhase" }
installing
total 12
-rw-r--r-- 1 _nixbld1 nixbld  158 Mar 26 21:58 .sandbox.sb
-rw-r--r-- 1 _nixbld1 nixbld 5104 Mar 26 21:58 env-vars
drwxr-xr-x 3 _nixbld1 nixbld   96 Jan  1  1970 source
mv: cannot stat 'Itsycal.app': No such file or directory
```

I suggest it stays `fetchurl` unless `fetchzip` requires extra stuff I'm not aware of that would fix this? 🤔

The diff for the output above:

```diff
diff --git a/pkgs/os-specific/darwin/itsycal/default.nix b/pkgs/os-specific/darwin/itsycal/default.nix
index 4ce7d3ae084f..85c07d6eeb9d 100644
--- a/pkgs/os-specific/darwin/itsycal/default.nix
+++ b/pkgs/os-specific/darwin/itsycal/default.nix
@@ -1,5 +1,5 @@
 { lib
-, fetchurl
+, fetchzip
 , stdenvNoCC
 , unzip
 }:
@@ -8,9 +8,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "itsycal";
   version = "0.15.3";
 
-  src = fetchurl {
+  src = fetchzip {
     url = "https://itsycal.s3.amazonaws.com/Itsycal-${finalAttrs.version}.zip";
-    hash = "sha256-5aJzSuqq31B33jW4lV8vuU3eurpZBoyIW/AOC9/pxng=";
+    hash = "sha256-jpTlJY7yAARrkHzreQKbFaKj0sYp950R0qPPcDeY6AE=";
   };
 
   sourceRoot = ".";
@@ -20,6 +20,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
+    ls -lA
     mkdir -p $out/Applications
     mv Itsycal.app $out/Applications
```
