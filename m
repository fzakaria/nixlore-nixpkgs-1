From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ollama with CUDA
Date: Wed, 10 Apr 2024 15:21:14 +0000
Message-ID: <303046.c2047843691@nixpkgs.nixlore.dev>
In-Reply-To: <303046@nixpkgs.nixlore.dev>
References: <303046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303046#issuecomment-2047843691
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is possible to enable CUDA for you system at `flakes.nix` (at config, or when importing `nixpkgs` as `config`) or as a usual configuration:
> 
> > nixpkgs.config.cudaSupport = true;
> 
> (This won't fix Ollama. But it enables CUDA for testing.)
> 
> I was able to reproduce this problem here: https://termbin.com/b7r4
> 
> > cannot find -lcudart_static: No such file or directory

Here are my modifications and I just don't have cuda detected in blender using this
```patch
diff --git a/flake.nix b/flake.nix
index 4dcb29a..3654a34 100644
--- a/flake.nix
+++ b/flake.nix
@@ -20,7 +20,9 @@
 
   inputs = {
 # Official NixOS package source, using nixos-unstable branch here
-    nixpkgs.url = "nixpkgs/nixos-unstable";
+    nixpkgs = {
+      url = "nixpkgs/nixos-unstable";
+    };
     nur.url = github:nix-community/NUR;
 
     lanzaboote = {
@@ -45,7 +47,10 @@
   outputs = { self, nixpkgs, home-manager, flatpaks, plasma-manager, nur, lanzaboote, ... }@inputs:
     let
     system = "x86_64-linux";
-    pkgs = import nixpkgs { inherit system; };
+    pkgs = import nixpkgs { 
+    	inherit system;  
+	config.cudaSupport = true;
+    };
   in {
     nixosConfigurations = {
       nixos-eymeric = nixpkgs.lib.nixosSystem {
diff --git a/home.nix b/home.nix
index 70e80f7..57f853b 100644
--- a/home.nix
+++ b/home.nix
@@ -165,7 +165,8 @@
       git-crypt
       delta
       skrooge
-      (blender.override { cudaSupport = true; })
+      blender
+      #(blender.override { cudaSupport = true; })
       skypeforlinux
       floorp
       fh
```
