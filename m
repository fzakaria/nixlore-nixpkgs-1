From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hyprgraphics: fix meta, add libspng
Date: Mon, 03 Mar 2025 08:09:32 +0000
Message-ID: <386634.patch.68ee5b742181@nixpkgs.nixlore.dev>
In-Reply-To: <386634@nixpkgs.nixlore.dev>
References: <386634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386634/commits/68ee5b742181ec766f306406341d6c65ad7da445
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+ cleanup
---
 pkgs/by-name/hy/hyprgraphics/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/hy/hyprgraphics/package.nix b/pkgs/by-name/hy/hyprgraphics/package.nix
index b6cf9820f4e8..7ae214efc537 100644
--- a/pkgs/by-name/hy/hyprgraphics/package.nix
+++ b/pkgs/by-name/hy/hyprgraphics/package.nix
@@ -9,6 +9,7 @@
   hyprutils,
   libjpeg,
   libjxl,
+  libspng,
   libwebp,
   pixman,
 }:
@@ -20,7 +21,7 @@ gcc14Stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "hyprgraphics";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-FFLJzFTyNhS7tBEEECx0B8Ye/bpmxhFVEKlECgMLc6c=";
   };
 
@@ -35,6 +36,7 @@ gcc14Stdenv.mkDerivation (finalAttrs: {
     hyprutils
     libjpeg
     libjxl
+    libspng
     libwebp
     pixman
   ];
@@ -47,10 +49,10 @@ gcc14Stdenv.mkDerivation (finalAttrs: {
   doCheck = true;
 
   meta = {
-    homepage = "https://github.com/hyprwm/hyprlang";
-    description = "Official implementation library for the hypr config language";
-    license = lib.licenses.lgpl3Only;
-    platforms = lib.platforms.all;
+    homepage = "https://github.com/hyprwm/hyprgraphics";
+    description = "Cpp graphics library for Hypr* ecosystem";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.linux ++ lib.platforms.freebsd;
     maintainers = lib.teams.hyprland.members;
   };
 })
