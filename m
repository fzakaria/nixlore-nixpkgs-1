From: "sanana" <umutinanerdogan@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipxe: drop unnecessary `gnu-efi` dependency
Date: Sun, 16 Mar 2025 17:22:40 +0000
Message-ID: <390434.patch.bd92bdb6ef40@nixpkgs.nixlore.dev>
In-Reply-To: <390434@nixpkgs.nixlore.dev>
References: <390434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390434/commits/bd92bdb6ef404c9c50eab94c34c826b4c42168b8
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out, iPXE doesn't use GNU-EFI but has its own tools for building
EFI PE binaries with a GNU toolchain, and as for headers it has a
vendored-in copy of EFI headers from TianoCore.
---
 pkgs/by-name/gn/gnu-efi/package.nix | 1 -
 pkgs/by-name/ip/ipxe/package.nix    | 2 --
 2 files changed, 3 deletions(-)

diff --git a/pkgs/by-name/gn/gnu-efi/package.nix b/pkgs/by-name/gn/gnu-efi/package.nix
index 4c61c8d4c3a3..455c7e0f4a36 100644
--- a/pkgs/by-name/gn/gnu-efi/package.nix
+++ b/pkgs/by-name/gn/gnu-efi/package.nix
@@ -41,7 +41,6 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.tests = {
     inherit
       fwupd-efi
-      ipxe
       syslinux
       ;
   };
diff --git a/pkgs/by-name/ip/ipxe/package.nix b/pkgs/by-name/ip/ipxe/package.nix
index c51d9684902b..f603c747e54d 100644
--- a/pkgs/by-name/ip/ipxe/package.nix
+++ b/pkgs/by-name/ip/ipxe/package.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   unstableGitUpdater,
   buildPackages,
-  gnu-efi,
   mtools,
   openssl,
   perl,
@@ -52,7 +51,6 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.21.1-unstable-2025-01-10";
 
   nativeBuildInputs = [
-    gnu-efi
     mtools
     openssl
     perl
