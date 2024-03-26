From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itsycal: init at 0.15.3
Date: Tue, 26 Mar 2024 22:22:05 +0000
Message-ID: <299294.rc1540180827@nixpkgs.nixlore.dev>
In-Reply-To: <299294.rc1540153347@nixpkgs.nixlore.dev>
References: <299294@nixpkgs.nixlore.dev> <299294.rc1540153347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299294#discussion_r1540180827
X-GitHub-Login: stepbrobd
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

This worked for me (haven't tested the app tho):

```diff
diff --git a/pkgs/os-specific/darwin/itsycal/default.nix b/pkgs/os-specific/darwin/itsycal/default.nix
index 4ce7d3ae084f..8d727e703650 100644
--- a/pkgs/os-specific/darwin/itsycal/default.nix
+++ b/pkgs/os-specific/darwin/itsycal/default.nix
@@ -1,5 +1,5 @@
 { lib
-, fetchurl
+, fetchzip
 , stdenvNoCC
 , unzip
 }:
@@ -8,20 +8,16 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "itsycal";
   version = "0.15.3";

-  src = fetchurl {
+  src = fetchzip {
     url = "https://itsycal.s3.amazonaws.com/Itsycal-${finalAttrs.version}.zip";
-    hash = "sha256-5aJzSuqq31B33jW4lV8vuU3eurpZBoyIW/AOC9/pxng=";
+    hash = "sha256-jpTlJY7yAARrkHzreQKbFaKj0sYp950R0qPPcDeY6AE=";
   };

-  sourceRoot = ".";
-
-  nativeBuildInputs = [ unzip ];
-
   installPhase = ''
     runHook preInstall

-    mkdir -p $out/Applications
-    mv Itsycal.app $out/Applications
+    mkdir -p $out/Applications/Itsycal.app
+    cp -R . $out/Applications/Itsycal.app

     runHook postInstall
   '';
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c014c268962a..973238d5c8e3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38276,6 +38276,8 @@ with pkgs;

   itsx = callPackage ../applications/science/biology/itsx { };

+  itsycal = callPackage ../os-specific/darwin/itsycal { };
+
   iv = callPackage ../applications/science/biology/iv {
     neuron-version = neuron.version;
   };
```
