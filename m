From: "nikolaizombie1" <fabio.matos999@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add nikolaizombie1
Date: Sat, 21 Dec 2024 23:41:00 +0000
Message-ID: <367239.patch.d0df3b9fedea@nixpkgs.nixlore.dev>
In-Reply-To: <367239@nixpkgs.nixlore.dev>
References: <367239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367239/commits/d0df3b9fedeafbc8523d065b2370fdf772ab6476
X-GitHub-Login: nikolaizombie1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                    |  6 ++++++
 pkgs/by-name/co/color-scheme-generator/package.nix | 10 +++++++---
 2 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2f9d4e57eb1e..ed209b07819c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16132,6 +16132,12 @@
     github = "NiklasVousten";
     githubId = 24965952;
   };
+  nikolaizombie1 = {
+    name = "Fabio J. Matos Nieves";
+    email = "fabio.matos999@gmail.com";
+    githubId = 70602908;
+    github = "nikolaizombie1";
+  };
   nikstur = {
     email = "nikstur@outlook.com";
     name = "nikstur";
diff --git a/pkgs/by-name/co/color-scheme-generator/package.nix b/pkgs/by-name/co/color-scheme-generator/package.nix
index 07e9e21d60bf..ab84cb6de799 100644
--- a/pkgs/by-name/co/color-scheme-generator/package.nix
+++ b/pkgs/by-name/co/color-scheme-generator/package.nix
@@ -5,6 +5,7 @@
   openssl,
   sqlite,
   pkg-config,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -30,15 +31,18 @@ rustPlatform.buildRustPackage rec {
     OPENSSL_NO_VENDOR = 1;
   };
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
-    description = "Quickly generate color schemes for waybar from an image.";
+    description = "Image-based color scheme generator for Waybar";
     longDescription = ''
       color_scheme_generator is a command line utility used to analyze images and generate color themes from them given a path to an image.
       This command line utility behaves like a standard UNIX utility where the path to the image can be either piped in or sent a command line argument.
       The intended purpose of this application is to automatically create color themes for Waybar, but it can be used for the bar in AwesomeWM or other applications to theme based on the on an image. This utility has a cache for the image analysis. This means that once an image has been analyzed once, the result will be saved in the cache and when an image is analyzed again, the results will be returned instantly
     '';
     homepage = "https://github.com/nikolaizombie1/color_scheme_generator";
-    license = with lib.licenses; [ gpl3 ];
-    maintainers = with lib.maintainers; [ nikolaizombie1 ];
+    changelog = "https://github.com/nikolaizombie1/color_scheme_generator/releases/tag/v${version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.nikolaizombie1 ];
   };
 }
