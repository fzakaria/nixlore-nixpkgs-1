From: "usertam" <code@usertam.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pcl: fix build on darwin
Date: Fri, 28 Feb 2025 02:17:07 +0000
Message-ID: <385701.patch.50a5ea49f361@nixpkgs.nixlore.dev>
In-Reply-To: <385701@nixpkgs.nixlore.dev>
References: <385701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385701/commits/50a5ea49f361f6bf716ceaf7536118fe01d2d7b8
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pc/pcl/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pc/pcl/package.nix b/pkgs/by-name/pc/pcl/package.nix
index 9d80edca070e..7f0c49b28e37 100644
--- a/pkgs/by-name/pc/pcl/package.nix
+++ b/pkgs/by-name/pc/pcl/package.nix
@@ -14,6 +14,7 @@
   libXt,
   libpcap,
   libusb1,
+  llvmPackages,
 
   # nativeBuildInputs
   boost,
@@ -58,6 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
     libpcap
     libsForQt5.qtbase
     libusb1
+    llvmPackages.openmp
   ];
 
   propagatedBuildInputs = [
@@ -84,9 +86,5 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ GaetanLepage ];
     platforms = with lib.platforms; linux ++ darwin;
-    badPlatforms = [
-      # fatal error: 'omp.h' file not found
-      lib.systems.inspect.patterns.isDarwin
-    ];
   };
 })
