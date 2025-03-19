From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] detox: 1.4.5 -> 2.0.0
Date: Wed, 19 Mar 2025 18:12:53 +0000
Message-ID: <391343.patch.587a8698a426@nixpkgs.nixlore.dev>
In-Reply-To: <391343@nixpkgs.nixlore.dev>
References: <391343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391343/commits/587a8698a42687e7ccf81be6c6cc5792c21531ef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dharple/detox/compare/v1.4.5...v2.0.0

Changelog: https://github.com/dharple/detox/blob/v2.0.0/CHANGELOG.md
---
 pkgs/by-name/de/detox/package.nix | 26 +++++++++++++++++---------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/de/detox/package.nix b/pkgs/by-name/de/detox/package.nix
index 8ce5c3496ccb..aa4aa5db4ef2 100644
--- a/pkgs/by-name/de/detox/package.nix
+++ b/pkgs/by-name/de/detox/package.nix
@@ -4,39 +4,47 @@
   fetchFromGitHub,
   flex,
   autoreconfHook,
+  automake,
+  autoconf-archive,
+  libtool,
+  pkg-config,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "detox";
-  version = "1.4.5";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "dharple";
     repo = "detox";
-    rev = "v${version}";
-    hash = "sha256-cTuK5EIimRVZ1nfuTa1ds6xrawYIAbwNNIkNONd9y4Q=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-MMzkUh3xyyChOI1Y/mQKjnxL439mntKiMVYXuW8cPWI=";
   };
 
   nativeBuildInputs = [
     flex
     autoreconfHook
+    automake
+    autoconf-archive
+    libtool
+    pkg-config
   ];
 
   hardeningDisable = [ "format" ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/dharple/detox";
     description = "Utility designed to clean up filenames";
-    changelog = "https://github.com/dharple/detox/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/dharple/detox/blob/v${finalAttrs.version}/CHANGELOG.md";
     longDescription = ''
       Detox is a utility designed to clean up filenames. It replaces
       difficult to work with characters, such as spaces, with standard
       equivalents. It will also clean up filenames with UTF-8 or Latin-1
       (or CP-1252) characters in them.
     '';
-    license = licenses.bsd3;
-    platforms = platforms.linux;
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.linux;
     maintainers = [ ];
     mainProgram = "detox";
   };
-}
+})
