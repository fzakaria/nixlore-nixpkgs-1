From: "l1npengtul" <l1npengtul@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] socalabs-papu: init at 1.2.0
Date: Fri, 24 Jan 2025 22:13:52 +0000
Message-ID: <376524.patch.1cd83581ef8d@nixpkgs.nixlore.dev>
In-Reply-To: <376524@nixpkgs.nixlore.dev>
References: <376524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376524/commits/1cd83581ef8d85dd4e29cca4dcff808bf5c1f075
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/socalabs-papu/package.nix | 21 ++++++---------------
 1 file changed, 6 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/so/socalabs-papu/package.nix b/pkgs/by-name/so/socalabs-papu/package.nix
index 3aeb53c6a08d..8b4b06b2f221 100644
--- a/pkgs/by-name/so/socalabs-papu/package.nix
+++ b/pkgs/by-name/so/socalabs-papu/package.nix
@@ -25,28 +25,19 @@
   ninja,
   writableTmpDirAsHomeHook,
   nix-update-script,
-  # Disable VST building by default, since NixOS doesn't have a VST license
+  # Disable VST building by default, since its unfree
   enableVST2 ? false,
 }:
-let
-  version = "1.2.0";
-in
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "socalabs-papu";
-  inherit version;
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "FigBug";
     repo = "PAPU";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-psSwQJwfCvsSgF72/K0WZQRqt0CoasVITLH69V4XcUg=";
     fetchSubmodules = true;
-    preFetch = ''
-      # can't clone using ssh
-      export GIT_CONFIG_COUNT=1
-      export GIT_CONFIG_KEY_0=url.https://github.com/.insteadOf
-      export GIT_CONFIG_VALUE_0=git@github.com:
-    '';
   };
 
   desktopItems = [
@@ -120,7 +111,7 @@ stdenv.mkDerivation {
     cp -r PAPU_artefacts/Release/LV2/PAPU.lv2 $out/lib/lv2
     cp -r PAPU_artefacts/Release/VST3/PAPU.vst3 $out/lib/vst3
 
-    install -Dm755 PAPU_artefacts/Release/Standalone/PAPU $out/bin
+    install -Dm555 PAPU_artefacts/Release/Standalone/PAPU $out/bin
 
     install -Dm444 $src/plugin/Resources/icon.png $out/share/pixmaps/PAPU.png
 
@@ -150,4 +141,4 @@ stdenv.mkDerivation {
     license = [ lib.licenses.gpl2 ] ++ lib.optional enableVST2 lib.licenses.unfree;
     maintainers = [ lib.maintainers.l1npengtul ];
   };
-}
+})
