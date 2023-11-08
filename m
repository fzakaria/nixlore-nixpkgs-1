From: "Noah Fontes" <noah@noahfontes.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] p4v: 2022.2.2336701 -> 2023.3.2495381, fix Qt-related crashes
Date: Wed, 08 Nov 2023 17:08:55 +0000
Message-ID: <266303.patch.0fffaaa1e8fd@nixpkgs.nixlore.dev>
In-Reply-To: <266303@nixpkgs.nixlore.dev>
References: <266303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266303/commits/0fffaaa1e8fd491a336c0b67898fe934afecd651
X-GitHub-Login: impl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/p4v/default.nix        |  20 ++-
 .../version-management/p4v/linux.nix          | 147 ++++++++++--------
 2 files changed, 92 insertions(+), 75 deletions(-)

diff --git a/pkgs/applications/version-management/p4v/default.nix b/pkgs/applications/version-management/p4v/default.nix
index 1004661499be..5661865e7d69 100644
--- a/pkgs/applications/version-management/p4v/default.nix
+++ b/pkgs/applications/version-management/p4v/default.nix
@@ -2,28 +2,32 @@
 , fetchurl
 , lib
 , callPackage
-, libsForQt5
 }:
 
 let
   # Upstream replaces minor versions, so use archived URLs.
   srcs = {
     "x86_64-linux" = fetchurl {
-      url = "https://web.archive.org/web/20220902181457id_/https://ftp.perforce.com/perforce/r22.2/bin.linux26x86_64/p4v.tgz";
-      sha256 = "8fdade4aafe25f568a61cfd80823aa90599c2a404b7c6b4a0862c84b07a9f8d2";
+      url = "https://web.archive.org/web/20231108005633id_/https://ftp.perforce.com/perforce/r23.3/bin.linux26x86_64/p4v.tgz";
+      sha256 = "18b275c2d96fb90cc94bb55b132e69f85fb2f4f3f34794d0c5ef7ed63271402a";
     };
     "x86_64-darwin" = fetchurl {
-      url = "https://web.archive.org/web/20220902194716id_/https://ftp.perforce.com/perforce/r22.2/bin.macosx1015x86_64/P4V.dmg";
-      sha256 = "c4a9460c0f849be193c68496c500f8a785c740f5bea5b5e7f617969c20be3cd7";
+      url = "https://web.archive.org/web/20231108010205id_/https://ftp.perforce.com/perforce/r23.3/bin.macosx12u/P4V.dmg";
+      sha256 = "2f846b6a2db71f44292f2137c4289f1294ab0c4ba55ab2f2495befd78b6a85c0";
+    };
+    "aarch64-darwin" = fetchurl {
+      url = "https://web.archive.org/web/20231108010205id_/https://ftp.perforce.com/perforce/r23.3/bin.macosx12u/P4V.dmg";
+      sha256 = "2f846b6a2db71f44292f2137c4289f1294ab0c4ba55ab2f2495befd78b6a85c0";
     };
   };
 
   mkDerivation =
     if stdenv.isDarwin then callPackage ./darwin.nix { }
-    else libsForQt5.callPackage ./linux.nix { };
-in mkDerivation {
+    else callPackage ./linux.nix { };
+in
+mkDerivation {
   pname = "p4v";
-  version = "2022.2.2336701";
+  version = "2023.3.2495381";
 
   src = srcs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
 
diff --git a/pkgs/applications/version-management/p4v/linux.nix b/pkgs/applications/version-management/p4v/linux.nix
index 6a9d6ba6aad4..e3dd780dd809 100644
--- a/pkgs/applications/version-management/p4v/linux.nix
+++ b/pkgs/applications/version-management/p4v/linux.nix
@@ -1,89 +1,102 @@
 { stdenv
-, autoPatchelfHook
-, cups
-, dbus
-, fontconfig
-, gccForLibs
-, libX11
-, libXcomposite
-, libXcursor
-, libXdamage
-, libXext
-, libXi
-, libXrandr
-, libXrender
-, libXtst
-, libinput
-, libxcb
-, libxkbcommon
-, nss
-, qttools
-, qtwebengine
-, xcbutilimage
-, xcbutilkeysyms
-, xcbutilrenderutil
-, xcbutilwm
+, copyDesktopItems
+, buildFHSEnv
+, makeDesktopItem
+, makeWrapper
 }:
 
 { pname, version, src, meta }:
 let
-  unwrapped = stdenv.mkDerivation {
-    pname = "${pname}-unwrapped";
-    inherit version src meta;
+  fhsEnv = buildFHSEnv {
+    name = "${pname}-fhs-env";
+    runScript = "";
 
-    nativeBuildInputs = [ autoPatchelfHook ];
-    buildInputs = [
+    targetPkgs = pkgs: with pkgs; [
+      xkeyboard_config
+      udev
+    ];
+
+    multiPkgs = pkgs: with pkgs; [
       cups
       dbus
+      expat
       fontconfig
+      freetype
       gccForLibs
-      libX11
-      libXcomposite
-      libXcursor
-      libXdamage
-      libXext
-      libXi
-      libXrandr
-      libXrender
-      libXtst
+      glib
+      libglvnd
       libinput
-      libxcb
       libxkbcommon
       nss
-      qttools
-      qtwebengine
-      xcbutilimage
-      xcbutilkeysyms
-      xcbutilrenderutil
-      xcbutilwm
+      nspr
+      xorg.libX11
+      xorg.libxcb
+      xorg.libxkbfile
+      xorg.libxshmfence
+      xorg.xcbutilimage
+      xorg.xcbutilkeysyms
+      xorg.xcbutilrenderutil
+      xorg.xcbutilwm
+      zlib
     ];
-
-    dontBuild = true;
-
-    # Don't wrap the Qt apps; upstream has its own wrapper scripts.
-    dontWrapQtApps = true;
-
-    installPhase = ''
-      mkdir -p $out
-      cp -r bin lib $out
-      addAutoPatchelfSearchPath $out/lib
-    '';
   };
 in
 stdenv.mkDerivation {
-  inherit pname version;
+  inherit pname version src meta;
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    makeWrapper
+  ];
 
-  # Build a "clean" version of the package so that we don't add extra ".bin" or
-  # configuration files to users' PATHs. We can't easily put the unwrapped
-  # package files in libexec (where they belong, probably) because the upstream
-  # wrapper scripts have the bin directory hardcoded.
-  buildCommand = ''
-    mkdir -p $out/bin
-    for f in p4admin p4merge p4v p4vc; do
-      ln -s ${unwrapped}/bin/$f $out/bin
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin $out/libexec/$pname $out/share/icons/hicolor/scalable/apps
+    cp -r bin lib $out/libexec/$pname
+
+    for app in p4admin p4merge p4v p4vc; do
+      makeWrapper ${fhsEnv}/bin/${pname}-fhs-env $out/bin/$app \
+        --add-flags $out/libexec/$pname/bin/$app
+    done
+
+    for app in p4admin p4merge p4v; do
+      cp lib/P4VResources/icons/$app.svg $out/share/icons/hicolor/scalable/apps/
     done
+
+    runHook postInstall
   '';
-  preferLocalBuild = true;
 
-  inherit (unwrapped) meta passthru;
+  desktopItems = map
+    ({ name, desktopName, genericName, comment }: makeDesktopItem {
+      inherit name desktopName genericName comment;
+      exec = name;
+      icon = name;
+      categories = [
+        "Development"
+        "RevisionControl"
+      ];
+    })
+    [
+      {
+        name = "p4admin";
+        desktopName = "P4Admin";
+        genericName = "Helix Admin Tool";
+        comment = "Manage and monitor Helix Core users and SCM operations";
+      }
+      {
+        name = "p4merge";
+        desktopName = "P4Merge";
+        genericName = "Helix Visual Merge Tool";
+        comment = "A three-way merging and side-by-side file comparison tool";
+      }
+      {
+        name = "p4v";
+        desktopName = "P4V";
+        genericName = "Helix Visual Client";
+        comment = "Graphical interface to versioned files in Helix Core";
+      }
+    ];
 }
