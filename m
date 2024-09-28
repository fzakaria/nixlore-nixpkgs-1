From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] entangle: fix build
Date: Sat, 28 Sep 2024 01:54:48 +0000
Message-ID: <344986.patch.7db7e2f7a73e@nixpkgs.nixlore.dev>
In-Reply-To: <344986@nixpkgs.nixlore.dev>
References: <344986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344986/commits/7db7e2f7a73e2de2b59691d453eddf6c2c30e4a7
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/entangle/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/en/entangle/package.nix b/pkgs/by-name/en/entangle/package.nix
index 1a606e7a5fe1..95db3a526845 100644
--- a/pkgs/by-name/en/entangle/package.nix
+++ b/pkgs/by-name/en/entangle/package.nix
@@ -28,6 +28,7 @@
   libraw,
   libselinux,
   libsepol,
+  lerc,
   libthai,
   libunwind,
   libxkbcommon,
@@ -38,6 +39,7 @@
   util-linux,
   xorg,
   zstd,
+  cmake,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -47,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitLab {
     owner = "entangle";
     repo = "entangle";
-    rev = "v${finalAttrs.version}";
+    rev = "refs/tags/v${finalAttrs.version}";
     sha256 = "hz2WSDOjriQSavFlDT+35x1X5MeInq80ZrSP1WR/td0=";
   };
 
@@ -71,6 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkgconf
     wrapGAppsHook3
     gobject-introspection
+    cmake
   ];
 
   buildInputs =
@@ -81,6 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
       elfutils
       gexiv2
       glib
+      lerc
       gst_all_1.gst-plugins-base
       gst_all_1.gstreamer
       gtk3
