From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] xcbuild: suppress warning for now
Date: Thu, 10 Oct 2024 22:37:59 +0000
Message-ID: <347814.patch.49834c3000ad@nixpkgs.nixlore.dev>
In-Reply-To: <347814@nixpkgs.nixlore.dev>
References: <347814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347814/commits/49834c3000ad469d560f73256d1e8133a8793a5f
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enabling this by default requires additional clean that will be done
after the Darwin refactor has been merged.
---
 pkgs/by-name/xc/xcbuild/package.nix | 43 +++++++++++++++--------------
 1 file changed, 22 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/xc/xcbuild/package.nix b/pkgs/by-name/xc/xcbuild/package.nix
index 3f2560caa203..956286adcc8d 100644
--- a/pkgs/by-name/xc/xcbuild/package.nix
+++ b/pkgs/by-name/xc/xcbuild/package.nix
@@ -23,27 +23,28 @@
   productBuildVer ? null,
 }:
 
-let
-  attrs = {
-    inherit
-      xcodePlatform
-      xcodeVer
-      sdkVer
-      productBuildVer
-      ;
-  };
-in
-assert lib.warnIf (lib.any (attr: attr != null) (lib.attrValues attrs)) ''
-  The following arguments are deprecated and do nothing: ${
-    lib.concatStringsSep ", " (lib.attrNames (lib.filterAttrs (_: value: value != null) attrs))
-  }
-
-  xcbuild will dynamically pick up the SDK and SDK version based
-  on the SDK used in nixpkgs. If you need to use a different SDK,
-  add the appropriate SDK to your package’s `buildInputs`.
-
-  See the stdenv documentation for how to use `apple-sdk`.
-'' true;
+# TODO(@reckenrode) enable this warning after uses in nixpkgs have been fixed
+#let
+#  attrs = {
+#    inherit
+#      xcodePlatform
+#      xcodeVer
+#      sdkVer
+#      productBuildVer
+#      ;
+#  };
+#in
+#assert lib.warnIf (lib.any (attr: attr != null) (lib.attrValues attrs)) ''
+#  The following arguments are deprecated and do nothing: ${
+#    lib.concatStringsSep ", " (lib.attrNames (lib.filterAttrs (_: value: value != null) attrs))
+#  }
+#
+#  xcbuild will dynamically pick up the SDK and SDK version based
+#  on the SDK used in nixpkgs. If you need to use a different SDK,
+#  add the appropriate SDK to your package’s `buildInputs`.
+#
+#  See the stdenv documentation for how to use `apple-sdk`.
+#'' true;
 
 let
   googletest = fetchFromGitHub {
