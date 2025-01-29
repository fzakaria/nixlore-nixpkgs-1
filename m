From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc-xtensa-lx106-embedded-8: init
Date: Wed, 29 Jan 2025 21:05:07 +0000
Message-ID: <375185.rc1934612924@nixpkgs.nixlore.dev>
In-Reply-To: <375185.rc1924298377@nixpkgs.nixlore.dev>
References: <375185@nixpkgs.nixlore.dev> <375185.rc1924298377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375185#discussion_r1934612924
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gc/gcc-xtensa-lx106-embedded-8/package.nix b/pkgs/by-name/gc/gcc-xtensa-lx106-embedded-8/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +      patchelf --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) "$f" || true
> +      patchelf --set-rpath ${
> +        lib.makeLibraryPath [
> +          "$out"
> +          stdenv.cc.cc
> +        ]
> +      } "$f" || true
> +    done

The following change works for me.

Notice: it still depends on python 2.7. I'm kind of against having this in nixpkgs now....

```diff
diff --git a/pkgs/by-name/gc/gcc-xtensa-lx106-embedded-8/package.nix b/pkgs/by-name/gc/gcc-xtensa-lx106-embedded-8/package.nix
index ed8bc17021fe..e2f20a79de3c 100644
--- a/pkgs/by-name/gc/gcc-xtensa-lx106-embedded-8/package.nix
+++ b/pkgs/by-name/gc/gcc-xtensa-lx106-embedded-8/package.nix
@@ -1,4 +1,9 @@
-{ lib, stdenv, fetchurl, }:
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+}:
 
 stdenv.mkDerivation rec {
   pname = "gcc-xtensa-lx106";
@@ -22,18 +27,22 @@ stdenv.mkDerivation rec {
       "Unsupported system: ${stdenv.hostPlatform.system}");
   };
 
-  dontBuild = true;
-  dontFixup = true;
+  autoPatchelfIgnoreMissingDeps = [
+    "libpython2.7.so.1.0"
+  ];
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    stdenv.cc.cc
+  ];
 
   installPhase = ''
+    runHook preInstall
     cp -r . $out
-    find $out -type f | while read f; do
-      patchelf "$f" > /dev/null 2>&1 || continue
-      patchelf --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) "$f" || true
-      patchelf --set-rpath ${
-        lib.makeLibraryPath [ "$out" stdenv.cc.cc ]
-      } "$f" || true
-    done
+    runHook postInstall
   '';
 
   meta = with lib; {

```
