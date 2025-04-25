From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] gz-utils: output doxygen documentation
Date: Fri, 25 Apr 2025 14:14:34 +0000
Message-ID: <401775.patch.253a895ca292@nixpkgs.nixlore.dev>
In-Reply-To: <401775@nixpkgs.nixlore.dev>
References: <401775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401775/commits/253a895ca292f6e42e30615757a98e7752d8eaf2
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gz/gz-utils/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/gz/gz-utils/package.nix b/pkgs/by-name/gz/gz-utils/package.nix
index 44cf73344f0b..ad948645599e 100644
--- a/pkgs/by-name/gz/gz-utils/package.nix
+++ b/pkgs/by-name/gz/gz-utils/package.nix
@@ -22,6 +22,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-fYzysdB608jfMb/EbqiGD4hXmPxcaVTUrt9Wx0dBlto=";
   };
 
+  outputs = [
+    "doc"
+    "out"
+  ];
+
   # Remove vendored gtest, use nixpkgs' version instead.
   postPatch = ''
     rm -r test/gtest_vendor
@@ -49,6 +54,12 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "GZ_UTILS_VENDOR_CLI11" false)
   ];
 
+  postBuild = ''
+    make doc
+
+    cp -r doxygen/html $doc
+  '';
+
   # Use gz-cmake's `propagatedNativeBuildInputs` for tests
   # by passing `gz-cmake` in `checkInputs`
   checkInputs = [
