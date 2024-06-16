From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linuxPackages_latest.rust-out-of-tree-module.updateScript: init
Date: Sun, 16 Jun 2024 13:20:20 +0000
Message-ID: <320249.patch.e02cd5ef6869@nixpkgs.nixlore.dev>
In-Reply-To: <320249@nixpkgs.nixlore.dev>
References: <320249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320249/commits/e02cd5ef68698f8ae2c29af7484e8ac814d8390b
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a version to the package to make the update script happy.
---
 pkgs/os-specific/linux/rust-out-of-tree-module/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/rust-out-of-tree-module/default.nix b/pkgs/os-specific/linux/rust-out-of-tree-module/default.nix
index 46ae88abb37d..bfe59c0e6fe8 100644
--- a/pkgs/os-specific/linux/rust-out-of-tree-module/default.nix
+++ b/pkgs/os-specific/linux/rust-out-of-tree-module/default.nix
@@ -1,6 +1,7 @@
-{ lib, fetchFromGitHub, kernel }:
+{ lib, fetchFromGitHub, kernel, unstableGitUpdater }:
 kernel.stdenv.mkDerivation {
-  name = "rust-out-of-tree-module";
+  pname = "rust-out-of-tree-module";
+  version = "0-unstable-2023-08-29";
 
   src = fetchFromGitHub {
     owner = "Rust-for-linux";
@@ -16,6 +17,8 @@ kernel.stdenv.mkDerivation {
   installFlags = [ "INSTALL_MOD_PATH=${placeholder "out"}" ];
   installTargets = [ "modules_install" ];
 
+  passthru.updateScript = unstableGitUpdater { };
+
   meta = {
     broken = !kernel.withRust;
     description = "Basic template for an out-of-tree Linux kernel module written in Rust";
