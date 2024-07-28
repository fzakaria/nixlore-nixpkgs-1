From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vcpkg: support builtin-baseline without git
Date: Sun, 28 Jul 2024 12:11:43 +0000
Message-ID: <329939.rc1694233803@nixpkgs.nixlore.dev>
In-Reply-To: <329939.rc1692718164@nixpkgs.nixlore.dev>
References: <329939@nixpkgs.nixlore.dev> <329939.rc1692718164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329939#discussion_r1694233803
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vc/vcpkg/package.nix b/pkgs/by-name/vc/vcpkg/package.nix
> @@ -41,6 +41,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>        ''}
>  
>        ln -s "$out/bin/vcpkg" "$out/share/vcpkg/vcpkg"
> +      echo '{ "readonly": true, "usegitregistry": true, "deployment": "Git", "embeddedsha": "f7423ee180c4b7f40d43402c2feb3859161ef625" }' > "$out/share/vcpkg/vcpkg-bundle.json"

@gracicot

> Nix can't do `src.currentGitHash` or something like that, right?

It looks like it can:

```diff
diff --git a/pkgs/by-name/vc/vcpkg/package.nix b/pkgs/by-name/vc/vcpkg/package.nix
index b9e51af8bc8b..8e1a668139f1 100644
--- a/pkgs/by-name/vc/vcpkg/package.nix
+++ b/pkgs/by-name/vc/vcpkg/package.nix
@@ -1,5 +1,4 @@
-{ fetchFromGitHub
-, stdenvNoCC
+{ stdenvNoCC
 , lib
 , vcpkg-tool
 , makeWrapper
@@ -10,11 +9,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "vcpkg";
   version = "2024.06.15";
 
-  src = fetchFromGitHub {
-    owner = "microsoft";
-    repo = "vcpkg";
-    rev = finalAttrs.version;
-    hash = "sha256-eDpMGDtC44eh0elLWV0r1H/WbpVdZ5qMedKh7Ct50Cs=";
+  src = builtins.fetchGit {
+    url = "https://github.com/microsoft/vcpkg";
+    ref = "refs/tags/${finalAttrs.version}";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -50,7 +47,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       # will checkout a remote instead of trying to do git operation in the vcpkg root
       #   https://github.com/microsoft/vcpkg-tool/blob/d272c0d4f5175b26bd56c6109d4c4935b791a157/src/vcpkg/vcpkgpaths.cpp#L920
       #   https://github.com/microsoft/vcpkg-tool/blob/d272c0d4f5175b26bd56c6109d4c4935b791a157/src/vcpkg/configuration.cpp#L718
-      echo '{ "readonly": true, "usegitregistry": true, "deployment": "Git", "embeddedsha": "f7423ee180c4b7f40d43402c2feb3859161ef625" }' > "$out/share/vcpkg/vcpkg-bundle.json"
+      echo '{ "readonly": true, "usegitregistry": true, "deployment": "Git", "embeddedsha": "${finalAttrs.src.rev}" }' > "$out/share/vcpkg/vcpkg-bundle.json"
       touch "$out/share/vcpkg/vcpkg.disable-metrics"
 
       runHook postInstall
```
