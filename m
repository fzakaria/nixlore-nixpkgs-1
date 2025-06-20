From: "Saterfield990" <traysaterfield@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vvvvvv: 2.4.2 -> 2.4.3
Date: Fri, 20 Jun 2025 08:14:05 +0000
Message-ID: <418367.patch.ac655dc07e92@nixpkgs.nixlore.dev>
In-Reply-To: <418367@nixpkgs.nixlore.dev>
References: <418367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418367/commits/ac655dc07e92cdfc9f5f12f5c6d51eac7174fef6
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vv/vvvvvv/package.nix | 27 +++++++++++++++------------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/vv/vvvvvv/package.nix b/pkgs/by-name/vv/vvvvvv/package.nix
index e2519a1e5845..a5ada1b62003 100644
--- a/pkgs/by-name/vv/vvvvvv/package.nix
+++ b/pkgs/by-name/vv/vvvvvv/package.nix
@@ -12,17 +12,18 @@
   SDL2,
   tinyxml-2,
   makeAndPlay ? false,
+  nix-update-script,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "vvvvvv";
-  version = "2.4.2";
+  version = "2.4.3";
 
   src = fetchFromGitHub {
     owner = "TerryCavanagh";
     repo = "VVVVVV";
-    rev = version;
-    hash = "sha256-SYXuA7RJ0x4d1Lyvmk/R2nofEt5k7OJ91X6w3sGQOhg=";
+    tag = finalAttrs.version;
+    hash = "sha256-IEspPNsKGWgukqmnb6nDORRetQp9jvUzJ/mSOTLGdmQ=";
     fetchSubmodules = true;
   };
 
@@ -57,7 +58,7 @@ stdenv.mkDerivation rec {
       type = "Application";
       name = "VVVVVV";
       desktopName = "VVVVVV";
-      comment = meta.description;
+      comment = finalAttrs.meta.description;
       exec = "vvvvvv";
       icon = "VVVVVV";
       terminal = false;
@@ -74,14 +75,16 @@ stdenv.mkDerivation rec {
     cp -r "$src/desktop_version/lang/" "$out/share/"
 
     wrapProgram $out/bin/vvvvvv \
-      --add-flags "-assets ${dataZip}" \
+      --add-flags "-assets ${finalAttrs.dataZip}" \
       --add-flags "-langdir $out/share/lang" \
       --add-flags "-fontsdir $out/share/fonts"
 
     runHook postInstall
   '';
 
-  meta = with lib; {
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
     description =
       "A retro-styled platform game"
       + lib.optionalString makeAndPlay " (redistributable, without original levels)";
@@ -94,9 +97,9 @@ stdenv.mkDerivation rec {
         (Redistributable version, doesn't include the original levels.)
       '';
     homepage = "https://thelettervsixtim.es";
-    changelog = "https://github.com/TerryCavanagh/VVVVVV/releases/tag/${src.rev}";
-    license = licenses.unfree;
-    maintainers = [ ];
-    platforms = platforms.unix;
+    changelog = "https://github.com/TerryCavanagh/VVVVVV/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.unfree;
+    mainProgram = "vvvvvv";
+    platforms = lib.platforms.unix;
   };
-}
+})
