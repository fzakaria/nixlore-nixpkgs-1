From: "ners" <ners@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libguestfs: 1.56.2 -> 1.60.0
Date: Sat, 12 Dec 2026 00:46:43 +0000
Message-ID: <601107.patch.af127073541a@nixpkgs.nixlore.dev>
In-Reply-To: <601107@nixpkgs.nixlore.dev>
References: <601107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601107/commits/af127073541aed509adad16aaafbef36a5022e83
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libguestfs-appliance/package.nix | 4 ++--
 pkgs/by-name/li/libguestfs/package.nix           | 9 ++-------
 2 files changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/li/libguestfs-appliance/package.nix b/pkgs/by-name/li/libguestfs-appliance/package.nix
index c6e6274dbd8c..671e5caad530 100644
--- a/pkgs/by-name/li/libguestfs-appliance/package.nix
+++ b/pkgs/by-name/li/libguestfs-appliance/package.nix
@@ -6,11 +6,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "libguestfs-appliance";
-  version = "1.56.0";
+  version = "1.58.1";
 
   src = fetchurl {
     url = "https://download.libguestfs.org/binaries/appliance/appliance-${version}.tar.xz";
-    hash = "sha256-YbJlNaogMyutdtc7d+etyJvdd//yE8tedsZfkGXJr54=";
+    hash = "sha256-Z3nOP8ggoowWB3KYkuU6G6QYvkSA9S4EV7s4HqtAinI=";
   };
 
   installPhase = ''
diff --git a/pkgs/by-name/li/libguestfs/package.nix b/pkgs/by-name/li/libguestfs/package.nix
index b2cf12097e50..b65751a24c67 100644
--- a/pkgs/by-name/li/libguestfs/package.nix
+++ b/pkgs/by-name/li/libguestfs/package.nix
@@ -46,11 +46,11 @@ assert appliance == null || lib.isDerivation appliance;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libguestfs";
-  version = "1.56.2";
+  version = "1.60.0";
 
   src = fetchurl {
     url = "https://libguestfs.org/download/${lib.versions.majorMinor finalAttrs.version}-stable/libguestfs-${finalAttrs.version}.tar.gz";
-    hash = "sha256-u0SJGnleC3khPO4sSRSVpt1ksh9ydEVZFzDX94kBaJo=";
+    hash = "sha256-dfr1Ypy3m+NYML63oNGBgC0WedN4ElTRPq1ZUcgfYQs=";
   };
 
   strictDeps = true;
@@ -133,11 +133,6 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals (!javaSupport) [ "--without-java" ];
 
   patches = [
-    (fetchpatch {
-      name = "libguestfs-fuse3.patch";
-      url = "https://salsa.debian.org/libvirt-team/libguestfs/-/raw/debian/1%251.56.2-5/debian/patches/Add-FUSE-3-support.patch";
-      hash = "sha256-kbOG80ewMgB03KmUxqBKZ0Ekz292zYD5qsa5n2ZuocE=";
-    })
     ./libguestfs-syms.patch
     # Fixes PERL Sys-Guestfs build failure
     ./Revert-perl-Pass-CFLAGS-through-extra_linker_flags.patch
