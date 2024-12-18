From: "Konrad Malik" <konrad.malik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] odafileconverter: move to by-name
Date: Wed, 18 Dec 2024 13:39:04 +0000
Message-ID: <366159.patch.0f62cb07925c@nixpkgs.nixlore.dev>
In-Reply-To: <366159@nixpkgs.nixlore.dev>
References: <366159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366159/commits/0f62cb07925c7ec57f0e014e2dd8717183dce696
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/odafileconverter/default.nix     | 73 -------------------
 pkgs/by-name/od/odafileconverter/package.nix  | 73 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 73 insertions(+), 75 deletions(-)
 delete mode 100644 pkgs/applications/graphics/odafileconverter/default.nix
 create mode 100644 pkgs/by-name/od/odafileconverter/package.nix

diff --git a/pkgs/applications/graphics/odafileconverter/default.nix b/pkgs/applications/graphics/odafileconverter/default.nix
deleted file mode 100644
index 9f9b104c1655..000000000000
--- a/pkgs/applications/graphics/odafileconverter/default.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  lib,
-  stdenv,
-  dpkg,
-  fetchurl,
-  qt6,
-  libGL,
-}:
-
-let
-  rpath = "$ORIGIN:${
-    lib.makeLibraryPath [
-      stdenv.cc.cc
-      qt6.qtbase
-      libGL
-    ]
-  }";
-
-in
-stdenv.mkDerivation rec {
-  pname = "oda-file-converter";
-  # To obtain the version you will need to run the following command:
-  #
-  # dpkg-deb -I ${odafileconverter.src} | grep Version
-  version = "25.11.0.0";
-
-  src = fetchurl {
-    # NB: this URL is not stable (i.e. the underlying file and the corresponding version will change over time)
-    url = "https://web.archive.org/web/20241212154957/https://www.opendesign.com/guestfiles/get?filename=ODAFileConverter_QT6_lnxX64_8.3dll_25.11.deb";
-    hash = "sha256-lykCOT9gmXZ3vGmak8mvrIMBEmGMJ/plmE3vkk9EjYo=";
-  };
-
-  buildInputs = [
-    qt6.qtbase
-  ];
-  nativeBuildInputs = [
-    dpkg
-    qt6.wrapQtAppsHook
-  ];
-
-  installPhase = ''
-    mkdir -p $out/bin $out/lib
-    cp -vr usr/bin/ODAFileConverter_${version} $out/libexec
-    cp -vr usr/share $out/share
-  '';
-
-  dontWrapQtApps = true;
-  fixupPhase = ''
-    echo "setting interpreter"
-    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $out/libexec/ODAFileConverter
-    patchelf --set-rpath '${rpath}' $out/libexec/ODAFileConverter
-    wrapQtApp $out/libexec/ODAFileConverter
-    mv $out/libexec/ODAFileConverter $out/bin
-
-    find $out/libexec -not -path "*/doc/*" -not -path "*/translations/*" -type f -executable | while read file; do
-      echo "patching $file"
-      patchelf --set-rpath '${rpath}' $file
-    done
-  '';
-
-  meta = with lib; {
-    description = "For converting between different versions of .dwg and .dxf";
-    homepage = "https://www.opendesign.com/guestfiles/oda_file_converter";
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    license = licenses.unfree;
-    maintainers = with maintainers; [
-      nagisa
-      konradmalik
-    ];
-    platforms = [ "x86_64-linux" ];
-    mainProgram = "ODAFileConverter";
-  };
-}
diff --git a/pkgs/by-name/od/odafileconverter/package.nix b/pkgs/by-name/od/odafileconverter/package.nix
new file mode 100644
index 000000000000..9f9b104c1655
--- /dev/null
+++ b/pkgs/by-name/od/odafileconverter/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  stdenv,
+  dpkg,
+  fetchurl,
+  qt6,
+  libGL,
+}:
+
+let
+  rpath = "$ORIGIN:${
+    lib.makeLibraryPath [
+      stdenv.cc.cc
+      qt6.qtbase
+      libGL
+    ]
+  }";
+
+in
+stdenv.mkDerivation rec {
+  pname = "oda-file-converter";
+  # To obtain the version you will need to run the following command:
+  #
+  # dpkg-deb -I ${odafileconverter.src} | grep Version
+  version = "25.11.0.0";
+
+  src = fetchurl {
+    # NB: this URL is not stable (i.e. the underlying file and the corresponding version will change over time)
+    url = "https://web.archive.org/web/20241212154957/https://www.opendesign.com/guestfiles/get?filename=ODAFileConverter_QT6_lnxX64_8.3dll_25.11.deb";
+    hash = "sha256-lykCOT9gmXZ3vGmak8mvrIMBEmGMJ/plmE3vkk9EjYo=";
+  };
+
+  buildInputs = [
+    qt6.qtbase
+  ];
+  nativeBuildInputs = [
+    dpkg
+    qt6.wrapQtAppsHook
+  ];
+
+  installPhase = ''
+    mkdir -p $out/bin $out/lib
+    cp -vr usr/bin/ODAFileConverter_${version} $out/libexec
+    cp -vr usr/share $out/share
+  '';
+
+  dontWrapQtApps = true;
+  fixupPhase = ''
+    echo "setting interpreter"
+    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $out/libexec/ODAFileConverter
+    patchelf --set-rpath '${rpath}' $out/libexec/ODAFileConverter
+    wrapQtApp $out/libexec/ODAFileConverter
+    mv $out/libexec/ODAFileConverter $out/bin
+
+    find $out/libexec -not -path "*/doc/*" -not -path "*/translations/*" -type f -executable | while read file; do
+      echo "patching $file"
+      patchelf --set-rpath '${rpath}' $file
+    done
+  '';
+
+  meta = with lib; {
+    description = "For converting between different versions of .dwg and .dxf";
+    homepage = "https://www.opendesign.com/guestfiles/oda_file_converter";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    license = licenses.unfree;
+    maintainers = with maintainers; [
+      nagisa
+      konradmalik
+    ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "ODAFileConverter";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c58ca66db966..9406a4010a79 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2607,8 +2607,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) AppKit Security;
   };
 
-  odafileconverter = callPackage ../applications/graphics/odafileconverter { };
-
   pastel = callPackage ../applications/misc/pastel {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
