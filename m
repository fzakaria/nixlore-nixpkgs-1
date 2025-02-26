From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpi-imager: 1.8.5 -> 1.9.0
Date: Wed, 26 Feb 2025 20:55:58 +0000
Message-ID: <385381.patch.ecae691634ef@nixpkgs.nixlore.dev>
In-Reply-To: <385381@nixpkgs.nixlore.dev>
References: <385381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385381/commits/ecae691634efc385db73b551194c05deaa1de7e4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rp/rpi-imager/package.nix | 36 +++++++++++++++-----------
 1 file changed, 21 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/rp/rpi-imager/package.nix b/pkgs/by-name/rp/rpi-imager/package.nix
index 3de04bd57cae..14cc7a16434f 100644
--- a/pkgs/by-name/rp/rpi-imager/package.nix
+++ b/pkgs/by-name/rp/rpi-imager/package.nix
@@ -7,22 +7,23 @@
   libarchive,
   nix-update-script,
   pkg-config,
-  qt5,
+  qt6,
   testers,
   util-linux,
   xz,
+  gnutls,
   enableTelemetry ? false,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rpi-imager";
-  version = "1.8.5";
+  version = "1.9.0";
 
   src = fetchFromGitHub {
     owner = "raspberrypi";
     repo = "rpi-imager";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JrotKMyAgQO3Y5RsFAar9N5/wDpWiBcy8RfvBWDiJMs=";
+    hash = "sha256-7rkoOKG0yMSIgQjqBBFUMgX/4szHn2NXoBR+5PnKlH4=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src";
@@ -32,10 +33,16 @@ stdenv.mkDerivation (finalAttrs: {
   # This patch removes the check.
   patches = [ ./lsblkCheckFix.patch ];
 
+  # avoid duplicate path prefixes
+  postPatch = ''
+    substituteInPlace dependencies/xz-5.6.2/CMakeLists.txt \
+      --replace-fail '\''${D}/' ""
+  '';
+
   nativeBuildInputs = [
     cmake
     pkg-config
-    qt5.wrapQtAppsHook
+    qt6.wrapQtAppsHook
     util-linux
   ];
 
@@ -43,16 +50,15 @@ stdenv.mkDerivation (finalAttrs: {
     [
       curl
       libarchive
-      qt5.qtbase
-      qt5.qtdeclarative
-      qt5.qtgraphicaleffects
-      qt5.qtquickcontrols2
-      qt5.qtsvg
-      qt5.qttools
+      qt6.qtbase
+      qt6.qtdeclarative
+      qt6.qtsvg
+      qt6.qttools
       xz
+      gnutls
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
-      qt5.qtwayland
+      qt6.qtwayland
     ];
 
   # Disable telemetry and update check.
@@ -69,17 +75,17 @@ stdenv.mkDerivation (finalAttrs: {
     updateScript = nix-update-script { };
   };
 
-  meta = with lib; {
+  meta = {
     description = "Raspberry Pi Imaging Utility";
     homepage = "https://github.com/raspberrypi/rpi-imager/";
     changelog = "https://github.com/raspberrypi/rpi-imager/releases/tag/v${finalAttrs.version}";
-    license = licenses.asl20;
+    license = lib.licenses.asl20;
     mainProgram = "rpi-imager";
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       ymarkus
       anthonyroussel
     ];
-    platforms = platforms.all;
+    platforms = lib.platforms.all;
     # does not build on darwin
     broken = stdenv.hostPlatform.isDarwin;
   };
