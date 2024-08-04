From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] staruml: moved to by-name
Date: Sun, 04 Aug 2024 06:10:54 +0000
Message-ID: <332171.patch.1faf483a6d09@nixpkgs.nixlore.dev>
In-Reply-To: <332171@nixpkgs.nixlore.dev>
References: <332171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332171/commits/1faf483a6d09b134d81104d3171e0ac9ae3d6ae5
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/staruml/package.nix | 80 +++++++++++++++++++++++++++++
 pkgs/tools/misc/staruml/default.nix | 80 -----------------------------
 pkgs/top-level/all-packages.nix     |  2 -
 3 files changed, 80 insertions(+), 82 deletions(-)
 create mode 100644 pkgs/by-name/st/staruml/package.nix
 delete mode 100644 pkgs/tools/misc/staruml/default.nix

diff --git a/pkgs/by-name/st/staruml/package.nix b/pkgs/by-name/st/staruml/package.nix
new file mode 100644
index 000000000000..634bdf0eb474
--- /dev/null
+++ b/pkgs/by-name/st/staruml/package.nix
@@ -0,0 +1,80 @@
+{ stdenv, lib, fetchurl
+, dpkg, wrapGAppsHook3
+, hicolor-icon-theme
+, gtk3, glib, systemd
+, xorg, nss, nspr
+, atk, at-spi2-atk, dbus
+, gdk-pixbuf, pango, cairo
+, expat, libdrm, mesa
+, alsa-lib, at-spi2-core, cups
+, libxkbcommon }:
+
+let
+  LD_LIBRARY_PATH = lib.makeLibraryPath [
+    glib gtk3 xorg.libXdamage
+    xorg.libX11 xorg.libxcb xorg.libXcomposite
+    xorg.libXcursor xorg.libXext xorg.libXfixes
+    xorg.libXi xorg.libXrender xorg.libXtst
+    xorg.libxshmfence libxkbcommon nss
+    nspr atk at-spi2-atk
+    dbus gdk-pixbuf pango cairo
+    xorg.libXrandr expat libdrm
+    mesa alsa-lib at-spi2-core
+    cups
+  ];
+in
+stdenv.mkDerivation (finalAttrs: {
+  version = "6.2.2";
+  pname = "staruml";
+
+  src = fetchurl {
+      url = "https://files.staruml.io/releases-v6/StarUML_${finalAttrs.version}_amd64.deb";
+      sha256 = "sha256-1zxrT7phXeQYNbWHWMyPuHiUglrPSMPP0bfAcfvt8dM=";
+    };
+
+  nativeBuildInputs = [ wrapGAppsHook3 dpkg ];
+  buildInputs = [ glib hicolor-icon-theme ];
+
+  unpackPhase = ''
+    mkdir pkg
+    dpkg-deb -x $src pkg
+    sourceRoot=pkg
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    mv opt $out
+
+    mv usr/share $out
+    rm -rf $out/share/doc
+
+    substituteInPlace $out/share/applications/staruml.desktop \
+      --replace "/opt/StarUML/staruml" "$out/bin/staruml"
+
+    mkdir -p $out/lib
+    ln -s ${stdenv.cc.cc.lib}/lib/libstdc++.so.6 $out/lib/
+    ln -s ${lib.getLib systemd}/lib/libudev.so.1 $out/lib/libudev.so.0
+
+    patchelf \
+      --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+      $out/opt/StarUML/staruml
+
+    ln -s $out/opt/StarUML/staruml $out/bin/staruml
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix LD_LIBRARY_PATH ':' $out/lib:${LD_LIBRARY_PATH}
+    )
+  '';
+
+  meta = with lib; {
+    description = "Sophisticated software modeler";
+    homepage = "https://staruml.io/";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    license = licenses.unfree;
+    maintainers = with maintainers; [ kashw2 ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "staruml";
+  };
+})
diff --git a/pkgs/tools/misc/staruml/default.nix b/pkgs/tools/misc/staruml/default.nix
deleted file mode 100644
index 634bdf0eb474..000000000000
--- a/pkgs/tools/misc/staruml/default.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{ stdenv, lib, fetchurl
-, dpkg, wrapGAppsHook3
-, hicolor-icon-theme
-, gtk3, glib, systemd
-, xorg, nss, nspr
-, atk, at-spi2-atk, dbus
-, gdk-pixbuf, pango, cairo
-, expat, libdrm, mesa
-, alsa-lib, at-spi2-core, cups
-, libxkbcommon }:
-
-let
-  LD_LIBRARY_PATH = lib.makeLibraryPath [
-    glib gtk3 xorg.libXdamage
-    xorg.libX11 xorg.libxcb xorg.libXcomposite
-    xorg.libXcursor xorg.libXext xorg.libXfixes
-    xorg.libXi xorg.libXrender xorg.libXtst
-    xorg.libxshmfence libxkbcommon nss
-    nspr atk at-spi2-atk
-    dbus gdk-pixbuf pango cairo
-    xorg.libXrandr expat libdrm
-    mesa alsa-lib at-spi2-core
-    cups
-  ];
-in
-stdenv.mkDerivation (finalAttrs: {
-  version = "6.2.2";
-  pname = "staruml";
-
-  src = fetchurl {
-      url = "https://files.staruml.io/releases-v6/StarUML_${finalAttrs.version}_amd64.deb";
-      sha256 = "sha256-1zxrT7phXeQYNbWHWMyPuHiUglrPSMPP0bfAcfvt8dM=";
-    };
-
-  nativeBuildInputs = [ wrapGAppsHook3 dpkg ];
-  buildInputs = [ glib hicolor-icon-theme ];
-
-  unpackPhase = ''
-    mkdir pkg
-    dpkg-deb -x $src pkg
-    sourceRoot=pkg
-  '';
-
-  installPhase = ''
-    mkdir -p $out/bin
-    mv opt $out
-
-    mv usr/share $out
-    rm -rf $out/share/doc
-
-    substituteInPlace $out/share/applications/staruml.desktop \
-      --replace "/opt/StarUML/staruml" "$out/bin/staruml"
-
-    mkdir -p $out/lib
-    ln -s ${stdenv.cc.cc.lib}/lib/libstdc++.so.6 $out/lib/
-    ln -s ${lib.getLib systemd}/lib/libudev.so.1 $out/lib/libudev.so.0
-
-    patchelf \
-      --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-      $out/opt/StarUML/staruml
-
-    ln -s $out/opt/StarUML/staruml $out/bin/staruml
-  '';
-
-  preFixup = ''
-    gappsWrapperArgs+=(
-      --prefix LD_LIBRARY_PATH ':' $out/lib:${LD_LIBRARY_PATH}
-    )
-  '';
-
-  meta = with lib; {
-    description = "Sophisticated software modeler";
-    homepage = "https://staruml.io/";
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    license = licenses.unfree;
-    maintainers = with maintainers; [ kashw2 ];
-    platforms = [ "x86_64-linux" ];
-    mainProgram = "staruml";
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 146daf3109aa..07c5899e87b9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12773,8 +12773,6 @@ with pkgs;
 
   stricat = callPackage ../tools/security/stricat { };
 
-  staruml = callPackage ../tools/misc/staruml { };
-
   stone-phaser = callPackage ../applications/audio/stone-phaser { };
 
   systrayhelper = callPackage ../tools/misc/systrayhelper { };
