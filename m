From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] corectrl: modernize
Date: Tue, 29 Oct 2024 17:46:37 +0000
Message-ID: <352151.patch.804ba7d9d936@nixpkgs.nixlore.dev>
In-Reply-To: <352151@nixpkgs.nixlore.dev>
References: <352151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352151/commits/804ba7d9d93619fe9d5256d482cbbff926863a58
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/co/corectrl/package.nix | 90 +++++++++++++++-------------
 1 file changed, 48 insertions(+), 42 deletions(-)

diff --git a/pkgs/by-name/co/corectrl/package.nix b/pkgs/by-name/co/corectrl/package.nix
index 83a645330da5..eb8437ae5a05 100644
--- a/pkgs/by-name/co/corectrl/package.nix
+++ b/pkgs/by-name/co/corectrl/package.nix
@@ -1,49 +1,42 @@
-{ lib, stdenv
-, fetchFromGitLab
-, extra-cmake-modules
-, botan3
-, libdrm
-, hwdata
-, mesa-demos
-, polkit
-, procps
-, pugixml
-, spdlog
-, util-linux
-, vulkan-tools
-, libsForQt5
-} :
+{
+  botan3,
+  extra-cmake-modules,
+  fetchFromGitLab,
+  hwdata,
+  lib,
+  libdrm,
+  libsForQt5,
+  mesa-demos,
+  polkit,
+  procps,
+  pugixml,
+  spdlog,
+  stdenv,
+  util-linux,
+  vulkan-tools,
+}:
 
-stdenv.mkDerivation rec{
+stdenv.mkDerivation (finalAttrs: {
   pname = "corectrl";
   version = "1.4.2";
 
   src = fetchFromGitLab {
     owner = "corectrl";
     repo = "corectrl";
-    rev = "v${version}";
+    rev = "refs/tags/v${finalAttrs.version}";
     hash = "sha256-WOljOakh177om7tLlroFwWO4gYsarfTCeVXX6+dmZs4=";
   };
-  patches = [
-    ./polkit-dir.patch
-  ];
 
   nativeBuildInputs = [
     extra-cmake-modules
     libsForQt5.wrapQtAppsHook
   ];
+
   buildInputs = [
     botan3
+    libdrm # TODO: report upstream that libdrm is not detected at configure time
     libsForQt5.karchive
     libsForQt5.kauth
-    libdrm
-    mesa-demos
-    polkit
-    procps
-    pugixml
-    spdlog
-    util-linux
-    vulkan-tools
     libsForQt5.qtbase
     libsForQt5.qtcharts
     libsForQt5.qtquickcontrols2
@@ -51,24 +44,38 @@ stdenv.mkDerivation rec{
     libsForQt5.qttools
     libsForQt5.qtxmlpatterns
     libsForQt5.quazip
+    mesa-demos
+    polkit
+    procps
+    pugixml
+    spdlog
+    util-linux
+    vulkan-tools
+  ];
+
+  patches = [
+    ./polkit-dir.patch
   ];
 
   cmakeFlags = [
-    "-DWITH_PCI_IDS_PATH=${hwdata}/share/hwdata/pci.ids"
     "-DINSTALL_DBUS_FILES_IN_PREFIX=true"
     "-DPOLKIT_POLICY_INSTALL_DIR=${placeholder "out"}/share/polkit-1/actions"
+    "-DWITH_PCI_IDS_PATH=${hwdata}/share/hwdata/pci.ids"
   ];
 
-  runtimeDeps = [ hwdata mesa-demos vulkan-tools util-linux procps ];
-  binPath = lib.makeBinPath runtimeDeps;
-
-  dontWrapQtApps = true;
+  runtimeInputs = [
+    hwdata
+    mesa-demos
+    procps
+    util-linux
+    vulkan-tools
+  ];
 
-  postInstall = ''
-    wrapQtApp $out/bin/corectrl --prefix PATH ":" ${binPath}
-  '';
+  qrWrapperArgs = [
+    "--prefix PATH : ${lib.makeBinPath finalAttrs.runtimeInputs}"
+  ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://gitlab.com/corectrl/corectrl/";
     description = "Control your computer hardware via application profiles";
     longDescription = ''
@@ -76,9 +83,8 @@ stdenv.mkDerivation rec{
       to control with ease your computer hardware using application profiles. It
       aims to be flexible, comfortable and accessible to regular users.
     '';
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ Scrumplex ];
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ Scrumplex ];
   };
-}
-# TODO: report upstream that libdrm is not detected at configure time
+})
