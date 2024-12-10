From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] inkscape: 1.3.2 -> 1.4
Date: Tue, 10 Dec 2024 16:38:33 +0000
Message-ID: <348253.rc1878442152@nixpkgs.nixlore.dev>
In-Reply-To: <348253.patch.5a072ae0ed1f@nixpkgs.nixlore.dev>
References: <348253@nixpkgs.nixlore.dev> <348253.patch.5a072ae0ed1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348253#discussion_r1878442152
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
> @@ -48,32 +46,36 @@
>  let
>    python3Env = python3.withPackages
>      (ps: with ps; [
> +      # tomlq --slurp 'map(.tool.poetry.dependencies | to_entries | map(.key)) | flatten | map(ascii_downcase) | unique' $(fd pyproject.toml ~/Dokumente/repos/inkscape-extensions)

Might be a good idea to add it to `passthru` so that people do not need to clone it manually. Also, this will ensure the correct version.

````diff
--- a/pkgs/applications/graphics/inkscape/default.nix
+++ b/pkgs/applications/graphics/inkscape/default.nix
@@ -44,6 +44,9 @@
 , wrapGAppsHook3
 , libepoxy
 , zlib
+, yq
+, fd
+, runCommand
 }:
 let
   python3Env = python3.withPackages
@@ -67,12 +70,12 @@ let
       pygobject3
     ] ++ inkex.propagatedBuildInputs);
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "inkscape";
   version = "1.3.2";
 
   src = fetchurl {
-    url = "https://inkscape.org/release/inkscape-${version}/source/archive/xz/dl/inkscape-${version}.tar.xz";
+    url = "https://inkscape.org/release/inkscape-${finalAttrs.version}/source/archive/xz/dl/inkscape-${finalAttrs.version}.tar.xz";
     sha256 = "sha256-29GETcRD/l4Q0+mohxROX7ciOFL/8ZHPte963qsOCGs=";
   };
 
@@ -182,7 +185,20 @@ stdenv.mkDerivation rec {
     done
   '';
 
-  passthru.tests.ps2pdf-plugin = callPackage ./test-ps2pdf-plugin.nix { };
+  passthru = {
+    tests.ps2pdf-plugin = callPackage ./test-ps2pdf-plugin.nix { };
+
+    pythonDependencies = runCommand "python-dependency-list" {
+      nativeBuildInputs = [
+        yq
+        fd
+      ];
+      inherit (finalAttrs) src;
+    } ''
+      unpackPhase
+        tomlq --slurp 'map(.tool.poetry.dependencies | to_entries | map(.key)) | flatten | map(ascii_downcase) | unique' $(fd pyproject.toml) > $out
+      '';
+  };
 
   meta = with lib; {
     description = "Vector graphics editor";
@@ -198,4 +214,4 @@ stdenv.mkDerivation rec {
       If you want to import .eps files install ps2edit.
     '';
   };
-}
+})
````
