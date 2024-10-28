From: "Tomo" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] exodus: move to by-name
Date: Mon, 28 Oct 2024 07:22:42 +0000
Message-ID: <351824.patch.f6a4aedd23d0@nixpkgs.nixlore.dev>
In-Reply-To: <351824@nixpkgs.nixlore.dev>
References: <351824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351824/commits/f6a4aedd23d095c0f81389405b8ea7fa56720d20
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockchains/exodus/default.nix            | 115 ------------------
 pkgs/by-name/ex/exodus/package.nix            | 115 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 115 insertions(+), 117 deletions(-)
 delete mode 100644 pkgs/applications/blockchains/exodus/default.nix
 create mode 100644 pkgs/by-name/ex/exodus/package.nix

diff --git a/pkgs/applications/blockchains/exodus/default.nix b/pkgs/applications/blockchains/exodus/default.nix
deleted file mode 100644
index a2a46d081f9e..000000000000
--- a/pkgs/applications/blockchains/exodus/default.nix
+++ /dev/null
@@ -1,115 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  unzip,
-  glib,
-  systemd,
-  nss,
-  nspr,
-  gtk3-x11,
-  pango,
-  atk,
-  cairo,
-  gdk-pixbuf,
-  xorg,
-  xorg_sys_opengl,
-  util-linux,
-  alsa-lib,
-  dbus,
-  at-spi2-atk,
-  cups,
-  vivaldi-ffmpeg-codecs,
-  libpulseaudio,
-  at-spi2-core,
-  libxkbcommon,
-  mesa,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "exodus";
-  version = "24.19.4";
-
-  src = fetchurl {
-    name = "exodus-linux-x64-${finalAttrs.version}.zip";
-    url = "https://downloads.exodus.com/releases/exodus-linux-x64-${finalAttrs.version}.zip";
-    curlOptsList = [
-      "--user-agent"
-      "Mozilla/5.0"
-    ];
-    hash = "sha256-+g7DdDrSVmBl1wCSCoJcO2gmbWQBnJUYqjT+GuDlCYw=";
-  };
-
-  nativeBuildInputs = [ unzip ];
-
-  installPhase = ''
-    mkdir -p $out/bin $out/share/applications
-    cp -r . $out
-    ln -s $out/Exodus $out/bin/Exodus
-    ln -s $out/bin/Exodus $out/bin/exodus
-    ln -s $out/exodus.desktop $out/share/applications
-    substituteInPlace $out/share/applications/exodus.desktop \
-          --replace 'Exec=bash -c "cd \`dirname %k\` && ./Exodus %u"' "Exec=Exodus %u"
-  '';
-
-  dontPatchELF = true;
-  dontBuild = true;
-
-  preFixup =
-    let
-      libPath = lib.makeLibraryPath [
-        glib
-        nss
-        nspr
-        gtk3-x11
-        pango
-        atk
-        cairo
-        gdk-pixbuf
-        xorg.libX11
-        xorg.libxcb
-        xorg.libXcomposite
-        xorg.libXcursor
-        xorg.libXdamage
-        xorg.libXext
-        xorg.libXfixes
-        xorg.libXi
-        xorg.libXrender
-        xorg.libxshmfence
-        xorg.libXtst
-        xorg_sys_opengl
-        util-linux
-        xorg.libXrandr
-        xorg.libXScrnSaver
-        alsa-lib
-        dbus.lib
-        at-spi2-atk
-        at-spi2-core
-        cups.lib
-        libpulseaudio
-        systemd
-        vivaldi-ffmpeg-codecs
-        libxkbcommon
-        mesa
-      ];
-    in
-    ''
-      patchelf \
-        --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-        --set-rpath "${libPath}" \
-        $out/Exodus
-    '';
-
-  meta = with lib; {
-    homepage = "https://www.exodus.io/";
-    description = "Top-rated cryptocurrency wallet with Trezor integration and built-in Exchange";
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    license = licenses.unfree;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [
-      mmahut
-      rople380
-      Crafter
-    ];
-  };
-})
diff --git a/pkgs/by-name/ex/exodus/package.nix b/pkgs/by-name/ex/exodus/package.nix
new file mode 100644
index 000000000000..a2a46d081f9e
--- /dev/null
+++ b/pkgs/by-name/ex/exodus/package.nix
@@ -0,0 +1,115 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  unzip,
+  glib,
+  systemd,
+  nss,
+  nspr,
+  gtk3-x11,
+  pango,
+  atk,
+  cairo,
+  gdk-pixbuf,
+  xorg,
+  xorg_sys_opengl,
+  util-linux,
+  alsa-lib,
+  dbus,
+  at-spi2-atk,
+  cups,
+  vivaldi-ffmpeg-codecs,
+  libpulseaudio,
+  at-spi2-core,
+  libxkbcommon,
+  mesa,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "exodus";
+  version = "24.19.4";
+
+  src = fetchurl {
+    name = "exodus-linux-x64-${finalAttrs.version}.zip";
+    url = "https://downloads.exodus.com/releases/exodus-linux-x64-${finalAttrs.version}.zip";
+    curlOptsList = [
+      "--user-agent"
+      "Mozilla/5.0"
+    ];
+    hash = "sha256-+g7DdDrSVmBl1wCSCoJcO2gmbWQBnJUYqjT+GuDlCYw=";
+  };
+
+  nativeBuildInputs = [ unzip ];
+
+  installPhase = ''
+    mkdir -p $out/bin $out/share/applications
+    cp -r . $out
+    ln -s $out/Exodus $out/bin/Exodus
+    ln -s $out/bin/Exodus $out/bin/exodus
+    ln -s $out/exodus.desktop $out/share/applications
+    substituteInPlace $out/share/applications/exodus.desktop \
+          --replace 'Exec=bash -c "cd \`dirname %k\` && ./Exodus %u"' "Exec=Exodus %u"
+  '';
+
+  dontPatchELF = true;
+  dontBuild = true;
+
+  preFixup =
+    let
+      libPath = lib.makeLibraryPath [
+        glib
+        nss
+        nspr
+        gtk3-x11
+        pango
+        atk
+        cairo
+        gdk-pixbuf
+        xorg.libX11
+        xorg.libxcb
+        xorg.libXcomposite
+        xorg.libXcursor
+        xorg.libXdamage
+        xorg.libXext
+        xorg.libXfixes
+        xorg.libXi
+        xorg.libXrender
+        xorg.libxshmfence
+        xorg.libXtst
+        xorg_sys_opengl
+        util-linux
+        xorg.libXrandr
+        xorg.libXScrnSaver
+        alsa-lib
+        dbus.lib
+        at-spi2-atk
+        at-spi2-core
+        cups.lib
+        libpulseaudio
+        systemd
+        vivaldi-ffmpeg-codecs
+        libxkbcommon
+        mesa
+      ];
+    in
+    ''
+      patchelf \
+        --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+        --set-rpath "${libPath}" \
+        $out/Exodus
+    '';
+
+  meta = with lib; {
+    homepage = "https://www.exodus.io/";
+    description = "Top-rated cryptocurrency wallet with Trezor integration and built-in Exchange";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    license = licenses.unfree;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [
+      mmahut
+      rople380
+      Crafter
+    ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d8c91ae92e68..5b19c5243911 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33856,8 +33856,6 @@ with pkgs;
 
   erigon = callPackage ../applications/blockchains/erigon { };
 
-  exodus = callPackage ../applications/blockchains/exodus { };
-
   faraday = callPackage ../applications/blockchains/faraday { };
 
   fulcrum = libsForQt5.callPackage ../applications/blockchains/fulcrum { };
