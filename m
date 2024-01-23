From: "GetPsyched" <priyanshu@getpsyched.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] banana-cursor: refactor to build from source and update meta
Date: Tue, 23 Jan 2024 11:54:20 +0000
Message-ID: <283199.patch.1eaac5791b38@nixpkgs.nixlore.dev>
In-Reply-To: <283199@nixpkgs.nixlore.dev>
References: <283199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283199/commits/1eaac5791b383754f65ac848c9eebe5e10996b46
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/banana-cursor/package.nix | 43 ++++++++++++++++-------
 1 file changed, 31 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ba/banana-cursor/package.nix b/pkgs/by-name/ba/banana-cursor/package.nix
index b89213c6d6fb..8467221c8de3 100644
--- a/pkgs/by-name/ba/banana-cursor/package.nix
+++ b/pkgs/by-name/ba/banana-cursor/package.nix
@@ -1,31 +1,50 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchFromGitHub,
+{ fetchFromGitHub
+, lib
+, stdenvNoCC
+
+, # build deps
+  clickgen
+, python3Packages
 }:
-stdenvNoCC.mkDerivation rec {
+
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "banana-cursor";
   version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "ful1e5";
     repo = "banana-cursor";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     sha256 = "sha256-PI7381xf/GctQTnfcE0W3M3z2kqbX4VexMf17C61hT8=";
   };
 
-  dontBuild = true;
+  nativeBuildInputs = [
+    clickgen
+    python3Packages.attrs
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    ctgen build.toml -p x11 -o $out
+
+    runHook postBuild
+  '';
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/share/icons
-    mv themes/Banana $out/share/icons
+    mv $out/Banana $out/share/icons
+
+    runHook postInstall
   '';
 
   meta = with lib; {
+    description = "The Banana Cursor";
     homepage = "https://github.com/ful1e5/banana-cursor";
-    description = "The banana cursor theme";
-    license = licenses.gpl3;
-    platforms = platforms.linux;
+    license = licenses.gpl3Plus;
     maintainers = with maintainers; [ yrd ];
+    platforms = platforms.linux;
   };
-}
+})
