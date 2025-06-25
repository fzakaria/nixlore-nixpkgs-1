From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nominatim-ui: add nixos test
Date: Wed, 25 Jun 2025 21:46:46 +0000
Message-ID: <420050.patch.96943417e738@nixpkgs.nixlore.dev>
In-Reply-To: <420050@nixpkgs.nixlore.dev>
References: <420050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420050/commits/96943417e73870620d6fff8b9d3613a641adb6dc
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nominatim-ui/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/no/nominatim-ui/package.nix b/pkgs/by-name/no/nominatim-ui/package.nix
index 323be48ae2cc..2efa4b66b1e8 100644
--- a/pkgs/by-name/no/nominatim-ui/package.nix
+++ b/pkgs/by-name/no/nominatim-ui/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   fetchYarnDeps,
+  nixosTests,
   writableTmpDirAsHomeHook,
   writeText,
 
@@ -10,7 +11,7 @@
   nodejs,
   yarn,
 
-  # Custom application configuration placed to theme/config.theme.js file
+  # Custom application configuration placed to theme/config.theme.js file.
   # For the list of available configuration options see
   # https://github.com/osm-search/nominatim-ui/blob/master/dist/config.defaults.js
   customConfig ? null,
@@ -83,6 +84,10 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.tests = {
+    inherit (nixosTests) nominatim;
+  };
+
   meta = {
     description = "Debugging user interface for Nominatim geocoder";
     homepage = "https://github.com/osm-search/nominatim-ui";
