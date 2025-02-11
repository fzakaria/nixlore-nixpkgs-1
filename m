From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flatpak: add `pkgsCross.aarch64-multiplatform` build to `passthru.tests`
Date: Tue, 11 Feb 2025 06:12:58 +0000
Message-ID: <381078.patch.cfaa3edae71d@nixpkgs.nixlore.dev>
In-Reply-To: <381078@nixpkgs.nixlore.dev>
References: <381078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381078/commits/cfaa3edae71d74e7ce738f259047a5773954a7a2
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was accidentally removed
---
 pkgs/by-name/fl/flatpak/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fl/flatpak/package.nix b/pkgs/by-name/fl/flatpak/package.nix
index fec07603366e..d77ec44a94d2 100644
--- a/pkgs/by-name/fl/flatpak/package.nix
+++ b/pkgs/by-name/fl/flatpak/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  pkgsCross,
   appstream,
   bison,
   bubblewrap,
@@ -221,6 +222,8 @@ stdenv.mkDerivation (finalAttrs: {
     };
 
     tests = {
+      cross-aarch64 = pkgsCross.aarch64-multiplatform.flatpak;
+
       pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
 
       validate-icon = runCommand "test-icon-validation" { } ''
