From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pocket-casts: 0.8.0 -> 0.9.0
Date: Fri, 14 Feb 2025 23:47:01 +0000
Message-ID: <382163.patch.d5801fe96a38@nixpkgs.nixlore.dev>
In-Reply-To: <382163@nixpkgs.nixlore.dev>
References: <382163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382163/commits/d5801fe96a380718c82d5ae97fbc717581ce4296
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/felicianotech/pocket-casts-desktop-app/compare/v0.8.0...v0.9.0
(cherry picked from commit 6ea4c4c1e84b163c1dbf828a53fd0b5d42a0ddfd)
---
 pkgs/by-name/po/pocket-casts/package.nix | 8 +++++---
 pkgs/top-level/all-packages.nix          | 2 +-
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/po/pocket-casts/package.nix b/pkgs/by-name/po/pocket-casts/package.nix
index b34c5eed3d01..7ff8546875e5 100644
--- a/pkgs/by-name/po/pocket-casts/package.nix
+++ b/pkgs/by-name/po/pocket-casts/package.nix
@@ -10,21 +10,23 @@
 
 buildNpmPackage rec {
   pname = "pocket-casts";
-  version = "0.8.0";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "felicianotech";
     repo = "pocket-casts-desktop-app";
     rev = "v${version}";
-    hash = "sha256-PwM9B2Qx4TxlcahQM/KEBTzWKc4cNrleDEYKg0m8bVE=";
+    hash = "sha256-5xn2uAjqIyWKQAruHLyho72HCYpbxyWlcTQ3LXXZy6M=";
   };
 
-  npmDepsHash = "sha256-WPuXTcHCKrwepITGtZFCIwylVAdYlI3cNsuhqx1AEYI=";
+  npmDepsHash = "sha256-nfTn2rs0XGraebI0rKlTECccc7KpRXf/+qOjj/5GPAw=";
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
 
   dontNpmBuild = true;
 
+  makeCacheWritable = true;
+
   desktopItems = [
     (makeDesktopItem {
       name = pname;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 31bcf9ab10d9..a9e14724b4ae 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2675,7 +2675,7 @@ with pkgs;
   patool = with python3Packages; toPythonApplication patool;
 
   pocket-casts = callPackage ../by-name/po/pocket-casts/package.nix {
-    electron = electron_32;
+    electron = electron_33;
   };
 
   pueue = darwin.apple_sdk_11_0.callPackage ../applications/misc/pueue {
