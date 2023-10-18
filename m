From: "Richard Marko" <srk@48.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] uboot: add x86 pxeboot patch fixing initrd size
Date: Wed, 18 Oct 2023 07:51:52 +0000
Message-ID: <261775.patch.14ea67da25bf@nixpkgs.nixlore.dev>
In-Reply-To: <261775@nixpkgs.nixlore.dev>
References: <261775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261775/commits/14ea67da25bf084ec4b24da9bdf44ef22a1cb208
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows us to run tests using `UbootQemuX86` again. The patch
will be included in the next uboot release and can be dropped.
---
 pkgs/misc/uboot/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 7f5c909a9f5b..d47deae68542 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -50,6 +50,15 @@ let
     patches = [
       # NixOS and 32-bit specific
       ./0001-rpi.env-allow-for-bigger-kernels.patch
+
+      # can be dropped after we update from 2023.10
+      # commit 1a075d4e0de7
+      # https://patchwork.ozlabs.org/project/uboot/patch/20230504134255.8510-4-thomas.mittelstaedt@de.bosch.com/
+      (fetchpatch {
+        name = "x86-pxeboot-bugfix-Set-variable-for-size-of-initrd.patch";
+        url = "https://patchwork.ozlabs.org/project/uboot/patch/20230504134255.8510-4-thomas.mittelstaedt@de.bosch.com/raw/";
+        hash = "sha256-TBAA6J+NWQ/GHzNVE8HElruOWnkiy3LI5o0bG6YiepI=";
+      })
     ] ++ extraPatches;
 
     postPatch = ''
