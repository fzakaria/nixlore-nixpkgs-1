From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lmstudio: 0.3.14-5 -> 0.3.15-11
Date: Fri, 25 Apr 2025 07:51:19 +0000
Message-ID: <401615.c2829642967@nixpkgs.nixlore.dev>
In-Reply-To: <401615@nixpkgs.nixlore.dev>
References: <401615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401615#issuecomment-2829642967
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update script is broken:

```diff
diff --git a/pkgs/by-name/lm/lmstudio/darwin.nix b/pkgs/by-name/lm/lmstudio/darwin.nix
index 9b2acdf5929a..f18a880feabe 100644
--- a/pkgs/by-name/lm/lmstudio/darwin.nix
+++ b/pkgs/by-name/lm/lmstudio/darwin.nix
@@ -7,6 +7,7 @@
   version,
   url,
   hash,
+  passthru,
 }:
 stdenv.mkDerivation {
   inherit meta pname version;
@@ -47,4 +48,6 @@ stdenv.mkDerivation {
     echo 'Copying extracted content into "sourceRoot"'
     cp -a $mnt/LM\ Studio.app $PWD/
   '';
+
+  inherit passthru;
 }
diff --git a/pkgs/by-name/lm/lmstudio/linux.nix b/pkgs/by-name/lm/lmstudio/linux.nix
index df9421c581c4..5b6e09171819 100644
--- a/pkgs/by-name/lm/lmstudio/linux.nix
+++ b/pkgs/by-name/lm/lmstudio/linux.nix
@@ -8,7 +8,7 @@
   meta,
   stdenv,
   lib,
-  patchelf,
+  passthru,
 }:
 let
   src = fetchurl { inherit url hash; };
@@ -21,6 +21,7 @@ appimageTools.wrapType2 {
     pname
     version
     src
+    passthru
     ;
 
   extraPkgs = pkgs: [ pkgs.ocl-icd ];
diff --git a/pkgs/by-name/lm/lmstudio/package.nix b/pkgs/by-name/lm/lmstudio/package.nix
index 0c9cfe05a178..564bc16982b0 100644
--- a/pkgs/by-name/lm/lmstudio/package.nix
+++ b/pkgs/by-name/lm/lmstudio/package.nix
@@ -12,8 +12,6 @@ let
   version_x86_64-linux = "0.3.15-10";
   hash_x86_64-linux = "sha256-0QPpsGeu3hb0l074e4/FRm44h4BDe82bQTvtqQ3ccks=";
 
-  passthru.updateScript = ./update.sh;
-
   meta = {
     description = "LM Studio is an easy to use desktop app for experimenting with local and open-source Large Language Models (LLMs)";
     homepage = "https://lmstudio.ai/";
@@ -31,6 +29,7 @@ in
 if stdenv.hostPlatform.isDarwin then
   callPackage ./darwin.nix {
     inherit pname meta;
+    passthru.updateScript = ./update.sh;
     version = version_aarch64-darwin;
     url =
       args.url
@@ -40,6 +39,7 @@ if stdenv.hostPlatform.isDarwin then
 else
   callPackage ./linux.nix {
     inherit pname meta;
+    passthru.updateScript = ./update.sh;
     version = version_x86_64-linux;
     url =
       args.url
```
