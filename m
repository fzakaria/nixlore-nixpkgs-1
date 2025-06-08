From: "GetPsyched" <priyanshu@getpsyched.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] banana-cursor: cleanup
Date: Sun, 08 Jun 2025 16:38:24 +0000
Message-ID: <415064.patch.3f2790352123@nixpkgs.nixlore.dev>
In-Reply-To: <415064@nixpkgs.nixlore.dev>
References: <415064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415064/commits/3f2790352123853e02326bb122bc27ee6f578a86
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/banana-cursor/package.nix | 27 ++++++-----------------
 1 file changed, 7 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/ba/banana-cursor/package.nix b/pkgs/by-name/ba/banana-cursor/package.nix
index 309b476ded8b..aabdbdef7dc1 100644
--- a/pkgs/by-name/ba/banana-cursor/package.nix
+++ b/pkgs/by-name/ba/banana-cursor/package.nix
@@ -1,11 +1,8 @@
 {
+  clickgen,
   fetchFromGitHub,
   lib,
   stdenvNoCC,
-
-  # build deps
-  clickgen,
-  python3Packages,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -15,40 +12,30 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ful1e5";
     repo = "banana-cursor";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-PI7381xf/GctQTnfcE0W3M3z2kqbX4VexMf17C61hT8=";
   };
 
   nativeBuildInputs = [
     clickgen
-    python3Packages.attrs
   ];
 
   buildPhase = ''
     runHook preBuild
 
-    ctgen build.toml -p x11 -o $out
+    ctgen build.toml --platforms x11 --bitmaps-dir bitmaps/Banana --out-dir $out/share/icons
 
     runHook postBuild
   '';
 
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/icons
-    mv $out/Banana $out/share/icons
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
+  meta = {
     description = "Banana Cursor";
     homepage = "https://github.com/ful1e5/banana-cursor";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
       getpsyched
       yrd
     ];
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
   };
 })
