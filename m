From: "Jeremy Baxter" <jeremy@baxters.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ldc: order function attributes
Date: Thu, 27 Mar 2025 08:23:34 +0000
Message-ID: <393645.patch.485bf1f47c02@nixpkgs.nixlore.dev>
In-Reply-To: <393645@nixpkgs.nixlore.dev>
References: <393645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393645/commits/485bf1f47c0213d31bb4fc6a8f4540fb225556b9
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ld/ldc/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ld/ldc/package.nix b/pkgs/by-name/ld/ldc/package.nix
index 645acbb779e8..365f3cd50416 100644
--- a/pkgs/by-name/ld/ldc/package.nix
+++ b/pkgs/by-name/ld/ldc/package.nix
@@ -2,6 +2,11 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  callPackage,
+  makeWrapper,
+  runCommand,
+  writeText,
+  targetPackages,
   cmake,
   ninja,
   llvm_18,
@@ -11,11 +16,6 @@
   gdb,
   unzip,
   darwin,
-  callPackage,
-  makeWrapper,
-  runCommand,
-  writeText,
-  targetPackages,
 
   ldcBootstrap ? callPackage ./bootstrap.nix { },
 }:
