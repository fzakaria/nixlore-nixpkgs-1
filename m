From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monado: 24.0.0 -> 25.0.0
Date: Sat, 19 Apr 2025 10:44:03 +0000
Message-ID: <400040.patch.0c9b3c1b9440@nixpkgs.nixlore.dev>
In-Reply-To: <400040@nixpkgs.nixlore.dev>
References: <400040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400040/commits/0c9b3c1b94409d8cd934fb85b63b5ec32389a7a6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.freedesktop.org/monado/monado/-/releases/v25.0.0

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit 65c2366c4dbf03f69724c7d80e4aa819efc04bfe)
---
 pkgs/by-name/mo/monado/package.nix | 17 +++--------------
 1 file changed, 3 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/mo/monado/package.nix b/pkgs/by-name/mo/monado/package.nix
index 9930e8fca566..989de9580709 100644
--- a/pkgs/by-name/mo/monado/package.nix
+++ b/pkgs/by-name/mo/monado/package.nix
@@ -11,7 +11,6 @@
   doxygen,
   eigen,
   elfutils,
-  fetchpatch2,
   glslang,
   gst-plugins-base,
   gstreamer,
@@ -66,14 +65,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "monado";
-  version = "24.0.0";
+  version = "25.0.0";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "monado";
     repo = "monado";
-    rev = "refs/tags/v${finalAttrs.version}";
-    hash = "sha256-lFy0VvaLD4Oyu2TZJnaIWjuaJUZjGGDJS0VsRfIUpcc=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-VxTxvw+ftqlh3qF5qWxpK1OJsRowkRXu0xEH2bDckUA=";
   };
 
   nativeBuildInputs = [
@@ -138,16 +137,6 @@ stdenv.mkDerivation (finalAttrs: {
       tracy
     ];
 
-  patches = [
-    # Remove this patch on the next update
-    # https://gitlab.freedesktop.org/monado/monado/-/merge_requests/2338
-    (fetchpatch2 {
-      name = "improve-reproducibility.patch";
-      url = "https://gitlab.freedesktop.org/monado/monado/-/commit/9819fb6dd61d2af5b2d993ed37b976760002b055.patch";
-      hash = "sha256-qpTF1Q64jl8ZnJzMtflrpHLahCqfde2DXA9/Avlc18I=";
-    })
-  ];
-
   cmakeFlags = [
     (lib.cmakeBool "XRT_FEATURE_SERVICE" serviceSupport)
     (lib.cmakeBool "XRT_HAVE_TRACY" tracingSupport)
