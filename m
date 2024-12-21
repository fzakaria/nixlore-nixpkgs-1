From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] lib2geom: Add passthru.tests
Date: Sat, 21 Dec 2024 17:47:43 +0000
Message-ID: <367171.patch.aeea7ebc5714@nixpkgs.nixlore.dev>
In-Reply-To: <367171@nixpkgs.nixlore.dev>
References: <367171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367171/commits/aeea7ebc571455f5e7f42a4b561c4670d8a1eb08
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inkscape is the primary consumer. Also make sure the cross compilation works.
---
 pkgs/by-name/li/lib2geom/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/li/lib2geom/package.nix b/pkgs/by-name/li/lib2geom/package.nix
index 9a6c86be98a9..1077a133290c 100644
--- a/pkgs/by-name/li/lib2geom/package.nix
+++ b/pkgs/by-name/li/lib2geom/package.nix
@@ -11,6 +11,8 @@
   double-conversion,
   gtest,
   lib,
+  inkscape,
+  pkgsCross,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -87,6 +89,17 @@ stdenv.mkDerivation (finalAttrs: {
       runHook postCheck
     '';
 
+  passthru = {
+    tests =
+      {
+        inherit inkscape;
+      }
+      # Make sure x86_64-linux -> aarch64-linux cross compilation works
+      // lib.optionalAttrs (stdenv.buildPlatform.system == "x86_64-linux") {
+        aarch64-cross = pkgsCross.aarch64-multiplatform.lib2geom;
+      };
+  };
+
   meta = with lib; {
     description = "Easy to use 2D geometry library in C++";
     homepage = "https://gitlab.com/inkscape/lib2geom";
