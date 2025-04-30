From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsupermesh: init at 2025.3.0
Date: Wed, 30 Apr 2025 19:46:53 +0000
Message-ID: <403098.c2843104723@nixpkgs.nixlore.dev>
In-Reply-To: <403098@nixpkgs.nixlore.dev>
References: <403098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403098#issuecomment-2843104723
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm that is weird, I would expect that mpi would be in buildInputs as well. 

The difference between the Python module and the shared object is that Python packages have `strictDeps = true;` on by default. you can replicate the failure with this diff:
```patch
diff --git a/pkgs/by-name/li/libsupermesh/package.nix b/pkgs/by-name/li/libsupermesh/package.nix
index 210fac519bb6..5cafab3e391c 100644
--- a/pkgs/by-name/li/libsupermesh/package.nix
+++ b/pkgs/by-name/li/libsupermesh/package.nix
@@ -10,6 +10,7 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
+  strictDeps = true;
   pname = "libsupermesh";
   version = "2025.3.0";
```

And the failure can be fixed with:
```patch 
diff --git a/pkgs/by-name/li/libsupermesh/package.nix b/pkgs/by-name/li/libsupermesh/package.nix
index 210fac519bb6..8c1d4a0c5ba9 100644
--- a/pkgs/by-name/li/libsupermesh/package.nix
+++ b/pkgs/by-name/li/libsupermesh/package.nix
@@ -10,6 +10,7 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
+  strictDeps = true;
   pname = "libsupermesh";
   version = "2025.3.0";
 
@@ -24,6 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     gfortran
     cmake
     ninja
+    mpi
   ];
 
   cmakeFlags = [
@@ -31,7 +33,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    mpi
     libspatialindex
     gfortran.cc.lib
   ];
```
Which doesn't really make sense to me. I'll try cross compiling it to see if it work like this.
