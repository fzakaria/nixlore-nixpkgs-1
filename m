From: "Qyriad" <qyriad@qyriad.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/installer: include git in the base profile
Date: Fri, 24 May 2024 23:27:39 +0000
Message-ID: <314424.patch.c90aff345685@nixpkgs.nixlore.dev>
In-Reply-To: <314424@nixpkgs.nixlore.dev>
References: <314424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314424/commits/c90aff345685ccd75f50c0fe3a5ea380b34f0ddc
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds the minimal version of Git in the minimal NixOS installation
CD, and otherwise uses the default value of `programs.git.package`

Effectively, the GUI installer live CDs will now have pkgs.git, and the
minimal live CDs will now have pkgs.gitMinimal.
---
 nixos/modules/installer/cd-dvd/installation-cd-minimal.nix | 4 +++-
 nixos/modules/profiles/base.nix                            | 2 ++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix b/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix
index 1932f90d4c36..5c8499c1160e 100644
--- a/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix
+++ b/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix
@@ -1,7 +1,7 @@
 # This module defines a small NixOS installation CD.  It does not
 # contain any graphical stuff.
 
-{ lib, ... }:
+{ lib, pkgs, ... }:
 
 {
   imports = [
@@ -9,6 +9,8 @@
     ./installation-cd-base.nix
   ];
 
+  programs.git.package = lib.mkOverride 500 pkgs.gitMinimal;
+
   # Causes a lot of uncached builds for a negligible decrease in size.
   environment.noXlibs = lib.mkOverride 500 false;
 
diff --git a/nixos/modules/profiles/base.nix b/nixos/modules/profiles/base.nix
index 9f32f85a61ec..3d0ee3aa11a5 100644
--- a/nixos/modules/profiles/base.nix
+++ b/nixos/modules/profiles/base.nix
@@ -46,6 +46,8 @@
     # Some compression/archiver tools.
     pkgs.unzip
     pkgs.zip
+
+    config.programs.git.package
   ];
 
   # Include support for various filesystems and tools to create / manipulate them.
