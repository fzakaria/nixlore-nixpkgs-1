From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mrustc.bootstrap: fix vendored openssl build
Date: Sun, 19 Jan 2025 12:41:42 +0000
Message-ID: <375039.patch.09f0dde0b532@nixpkgs.nixlore.dev>
In-Reply-To: <375039@nixpkgs.nixlore.dev>
References: <375039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375039/commits/09f0dde0b532246c3a4d9fb32d7d5e3d60949167
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Add perl, needed to run openssl's Configure script
* Remove no-longer-used openssl from input derivation
---
 pkgs/development/compilers/mrustc/bootstrap.nix | 6 +++---
 pkgs/top-level/all-packages.nix                 | 4 +---
 2 files changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/mrustc/bootstrap.nix b/pkgs/development/compilers/mrustc/bootstrap.nix
index d0907faa8c66..c95687257749 100644
--- a/pkgs/development/compilers/mrustc/bootstrap.nix
+++ b/pkgs/development/compilers/mrustc/bootstrap.nix
@@ -7,10 +7,10 @@
   llvm_12,
   libffi,
   cmake,
+  perl,
   python3,
   zlib,
   libxml2,
-  openssl,
   pkg-config,
   curl,
   which,
@@ -56,6 +56,7 @@ stdenv.mkDerivation rec {
     cmake
     mrustc
     mrustc-minicargo
+    perl
     pkg-config
     python3
     time
@@ -68,8 +69,7 @@ stdenv.mkDerivation rec {
     zlib
     libxml2
     # for cargo
-    openssl
-    (curl.override { inherit openssl; })
+    curl
   ];
 
   makeFlags = [
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2a9a047d7768..16b14e478834 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6614,9 +6614,7 @@ with pkgs;
 
   mrustc = callPackage ../development/compilers/mrustc { };
   mrustc-minicargo = callPackage ../development/compilers/mrustc/minicargo.nix { };
-  mrustc-bootstrap = callPackage ../development/compilers/mrustc/bootstrap.nix {
-    openssl = openssl_1_1;
-  };
+  mrustc-bootstrap = callPackage ../development/compilers/mrustc/bootstrap.nix { };
 
   rustPackages_1_83 = rust_1_83.packages.stable;
   rustPackages = rustPackages_1_83;
