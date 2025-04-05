From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] meshlab: add darwin support
Date: Sat, 05 Apr 2025 11:11:32 +0000
Message-ID: <396295.patch.47703c4434be@nixpkgs.nixlore.dev>
In-Reply-To: <396295@nixpkgs.nixlore.dev>
References: <396295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396295/commits/47703c4434bebbae89c1192d0c7346d058fc9d92
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meshlab/package.nix | 45 ++++++++++++++++++++++++-----
 pkgs/top-level/all-packages.nix     |  5 ++++
 2 files changed, 42 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/me/meshlab/package.nix b/pkgs/by-name/me/meshlab/package.nix
index 02c320270d5a..bb9781aced4d 100644
--- a/pkgs/by-name/me/meshlab/package.nix
+++ b/pkgs/by-name/me/meshlab/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  llvmPackages,
   libsForQt5,
   libGLU,
   lib3ds,
@@ -94,10 +95,12 @@ stdenv.mkDerivation (finalAttrs: {
     corto
     openctm
     structuresynth
+  ]
+  ++ lib.optionals stdenv.cc.isClang [
+    llvmPackages.openmp
   ];
 
-  preConfigure = ''
-    substituteAll ${./meshlab.desktop} resources/linux/meshlab.desktop
+  postPatch = ''
     substituteInPlace src/external/tinygltf.cmake \
       --replace-fail '$'{MESHLAB_EXTERNAL_DOWNLOAD_DIR}/tinygltf-2.6.3 ${tinygltf-src}
     substituteInPlace src/external/libigl.cmake \
@@ -112,6 +115,16 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-warn "MD5 ''${SSYNTH_MD5}" ""
     substituteInPlace src/common_gui/CMakeLists.txt \
       --replace-warn "MESHLAB_LIB_INSTALL_DIR" "CMAKE_INSTALL_LIBDIR"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    substituteAll ${./meshlab.desktop} resources/linux/meshlab.desktop
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace src/meshlab/CMakeLists.txt \
+      --replace-fail "set_additional_settings_info_plist(" "# set_additional_settings_info_plist(" \
+      --replace-fail "	TARGET meshlab" "#	TARGET meshlab" \
+      --replace-fail "	FILE \''${MESHLAB_BUILD_DISTRIB_DIR}/meshlab.app/Contents/Info.plist)" \
+                     "#	FILE \''${MESHLAB_BUILD_DISTRIB_DIR}/meshlab.app/Contents/Info.plist)"
   '';
 
   cmakeFlags = [
@@ -119,15 +132,31 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ cmakeFlagsDisallowDownload;
 
-  postFixup = ''
-    patchelf --add-needed $out/lib/meshlab/libmeshlab-common.so $out/bin/.meshlab-wrapped
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/{Applications,bin,lib}
+    mv $out/meshlab.app $out/Applications/
+    ln $out/Applications/meshlab.app/Contents/Frameworks/libmeshlab-common.dylib $out/lib/
+    makeWrapper $out/{Applications/meshlab.app/Contents/MacOS,bin}/meshlab
   '';
 
+  # The hook will wrap all the plugin binaries, make they are not a
+  # valid plugin. So we have to wrap the main app manually.
+  # See: https://github.com/NixOS/nixpkgs/pull/396295#issuecomment-3137779781
+  dontWrapQtApps = stdenv.hostPlatform.isDarwin;
+
   # display a black screen on wayland, so force XWayland for now.
   # Might be fixed when upstream will be ready for Qt6.
-  qtWrapperArgs = [
-    "--set QT_QPA_PLATFORM xcb"
-  ];
+  qtWrapperArgs = lib.optional stdenv.hostPlatform.isLinux "--set QT_QPA_PLATFORM xcb";
+
+  postFixup =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      patchelf --add-needed $out/lib/meshlab/libmeshlab-common.so $out/bin/.meshlab-wrapped
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      wrapQtApp "$out/Applications/meshlab.app/Contents/MacOS/meshlab"
+      install_name_tool -change libopenctm.dylib "${lib.getOutput "out" openctm}/lib/libopenctm.dylib" \
+        "$out/Applications/meshlab.app/Contents/PlugIns/libio_ctm.so"
+    '';
 
   meta = {
     description = "System for processing and editing 3D triangular meshes";
@@ -135,6 +164,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.meshlab.net/";
     license = lib.licenses.gpl3Only;
     maintainers = [ ];
-    platforms = with lib.platforms; linux;
+    platforms = with lib.platforms; linux ++ darwin;
   };
 })
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e5f6ca7bd24b..99519b4bbbc0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13008,6 +13008,11 @@ with pkgs;
 
   mercurialFull = mercurial.override { fullBuild = true; };
 
+  meshlab = callPackage ../by-name/me/meshlab/package.nix {
+    stdenv = if stdenv.hostPlatform.isDarwin then llvmPackages_18.stdenv else stdenv;
+    llvmPackages = llvmPackages_18;
+  };
+
   meshcentral = callPackage ../tools/admin/meshcentral { };
 
   michabo = libsForQt5.callPackage ../applications/misc/michabo { };
