From: "majiru" <majiru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dolphin-emu: fix build, use bundled zlib-ng
Date: Tue, 31 Oct 2023 02:54:29 +0000
Message-ID: <264325.c1786357262@nixpkgs.nixlore.dev>
In-Reply-To: <264325@nixpkgs.nixlore.dev>
References: <264325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264325#issuecomment-1786357262
X-GitHub-Login: majiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking a look at this.

I think something strange here is going on here with how zlib is getting included. The top level CMakeList file in the dolphin code seems to indicate that zlib should be replaced with zlib-ng for all of the project. But I noticed that the generated Makefile's seem to still link against both zlib and zlib-ng. I suspect by changing this we would just cause dolphin to use it's vendored version of zlib-ng. I gave the following a test and it seems to also fix the build issue.  I think using their vendored variant is fine.

```
diff --git a/pkgs/applications/emulators/dolphin-emu/default.nix b/pkgs/applications/emulators/dolphin-emu/default.nix
index 6e3f93701c0b..553503b8f91c 100644
--- a/pkgs/applications/emulators/dolphin-emu/default.nix
+++ b/pkgs/applications/emulators/dolphin-emu/default.nix
@@ -38,7 +38,6 @@
 , vulkan-loader
 , xxHash
 , xz
-, zlib-ng
 
   # Used in passthru
 , common-updater-scripts
@@ -78,6 +77,8 @@ stdenv.mkDerivation rec {
     ./find-minizip-ng.patch
   ];
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     stdenv.cc
     cmake
@@ -118,7 +119,6 @@ stdenv.mkDerivation rec {
     sfml
     xxHash
     xz # LibLZMA
-    zlib-ng
   ] ++ lib.optionals stdenv.isLinux [
     alsa-lib
     bluez
```
