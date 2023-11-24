From: "Lillian-Violet" <git@gladtherescake.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] Update azure data studio
Date: Fri, 24 Nov 2023 13:14:44 +0000
Message-ID: <269635.patch.d3a05ecd7505@nixpkgs.nixlore.dev>
In-Reply-To: <269635@nixpkgs.nixlore.dev>
References: <269635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269635/commits/d3a05ecd75051d38a3496753d1ddd603f8d9cc0e
X-GitHub-Login: Lillian-Violet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/azuredatastudio/default.nix          | 310 +++++++++---------
 1 file changed, 154 insertions(+), 156 deletions(-)

diff --git a/pkgs/applications/misc/azuredatastudio/default.nix b/pkgs/applications/misc/azuredatastudio/default.nix
index 0a8d24325bdf..d5de755e507c 100644
--- a/pkgs/applications/misc/azuredatastudio/default.nix
+++ b/pkgs/applications/misc/azuredatastudio/default.nix
@@ -1,39 +1,38 @@
-{ stdenv
-, lib
-, fetchurl
-, copyDesktopItems
-, makeDesktopItem
-, makeWrapper
-, alsa-lib
-, at-spi2-atk
-, at-spi2-core
-, cairo
-, cups
-, curl
-, dbus
-, expat
-, gdk-pixbuf
-, glib
-, gnutar
-, gtk3
-, icu
-, libdrm
-, libunwind
-, libuuid
-, libxkbcommon
-, mesa
-, nspr
-, nss
-, openssl
-, pango
-, systemd
-, xorg
-, zlib
+{
+  stdenv,
+  lib,
+  fetchurl,
+  copyDesktopItems,
+  makeDesktopItem,
+  makeWrapper,
+  alsa-lib,
+  at-spi2-atk,
+  at-spi2-core,
+  cairo,
+  cups,
+  curl,
+  dbus,
+  expat,
+  gdk-pixbuf,
+  glib,
+  gnutar,
+  gtk3,
+  icu,
+  libdrm,
+  libunwind,
+  libuuid,
+  libxkbcommon,
+  mesa,
+  nspr,
+  nss,
+  openssl,
+  pango,
+  systemd,
+  xorg,
+  zlib,
 }:
-
 # from justinwoo/azuredatastudio-nix
 # https://github.com/justinwoo/azuredatastudio-nix/blob/537c48aa3981cd1a82d5d6e508ab7e7393b3d7c8/default.nix
-
 let
   desktopItem = makeDesktopItem {
     name = "azuredatastudio";
@@ -44,9 +43,9 @@ let
     icon = "azuredatastudio";
     startupNotify = true;
     startupWMClass = "azuredatastudio";
-    categories = [ "Utility" "TextEditor" "Development" "IDE" ];
-    mimeTypes = [ "text/plain" "inode/directory" "application/x-azuredatastudio-workspace" ];
-    keywords = [ "azuredatastudio" ];
+    categories = ["Utility" "TextEditor" "Development" "IDE"];
+    mimeTypes = ["text/plain" "inode/directory" "application/x-azuredatastudio-workspace"];
+    keywords = ["azuredatastudio"];
     actions.new-empty-window = {
       name = "New Empty Window";
       exec = "azuredatastudio --no-sandbox --new-window %F";
@@ -63,135 +62,134 @@ let
     icon = "azuredatastudio";
     startupNotify = true;
     startupWMClass = "azuredatastudio";
-    categories = [ "Utility" "TextEditor" "Development" "IDE" ];
-    mimeTypes = [ "x-scheme-handler/azuredatastudio" ];
-    keywords = [ "azuredatastudio" ];
+    categories = ["Utility" "TextEditor" "Development" "IDE"];
+    mimeTypes = ["x-scheme-handler/azuredatastudio"];
+    keywords = ["azuredatastudio"];
     noDisplay = true;
   };
 in
-stdenv.mkDerivation rec {
+  stdenv.mkDerivation rec {
+    pname = "azuredatastudio";
+    version = "1.47.0";
 
-  pname = "azuredatastudio";
-  version = "1.47.0";
+    desktopItems = [desktopItem urlHandlerDesktopItem];
 
-  desktopItems = [ desktopItem urlHandlerDesktopItem ];
+    src = fetchurl {
+      name = "${pname}-${version}.tar.gz";
+      url = "https://azuredatastudio-update.azurewebsites.net/${version}/linux-x64/stable";
+      sha256 = "sha256-DglBef+4g9Daj9vpchoyQCMDv2j0EURfLdhzEvw8Jsc=";
+    };
 
-  src = fetchurl {
-    name = "${pname}-${version}.tar.gz";
-    url = "https://azuredatastudio-update.azurewebsites.net/${version}/linux-x64/stable";
-    sha256 = "sha256-0000000000000000000000000000000000000000000=";
-  };
+    nativeBuildInputs = [
+      makeWrapper
+      copyDesktopItems
+    ];
 
-  nativeBuildInputs = [
-    makeWrapper
-    copyDesktopItems
-  ];
-
-  buildInputs = [
-    libuuid
-    at-spi2-core
-    at-spi2-atk
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/pixmaps
-    cp ${targetPath}/resources/app/resources/linux/code.png $out/share/pixmaps/azuredatastudio.png
-
-    runHook postInstall
-  '';
-
-  # change this to azuredatastudio-insiders for insiders releases
-  edition = "azuredatastudio";
-  targetPath = "$out/${edition}";
-
-  unpackPhase = ''
-    mkdir -p ${targetPath}
-    ${gnutar}/bin/tar xf $src --strip 1 -C ${targetPath}
-  '';
-
-  sqltoolsserviceRpath = lib.makeLibraryPath [
-    stdenv.cc.cc
-    libunwind
-    libuuid
-    icu
-    openssl
-    zlib
-    curl
-  ];
-
-  # this will most likely need to be updated when azuredatastudio's version changes
-  sqltoolsservicePath = "${targetPath}/resources/app/extensions/mssql/sqltoolsservice/Linux/4.7.1.6";
-
-  rpath = lib.concatStringsSep ":" [
-    (lib.makeLibraryPath [
-      alsa-lib
+    buildInputs = [
+      libuuid
+      at-spi2-core
       at-spi2-atk
-      cairo
-      cups
-      dbus
-      expat
-      gdk-pixbuf
-      glib
-      gtk3
-      mesa
-      nss
-      nspr
-      libdrm
-      xorg.libX11
-      xorg.libxcb
-      xorg.libXcomposite
-      xorg.libXdamage
-      xorg.libXext
-      xorg.libXfixes
-      xorg.libXrandr
-      xorg.libxshmfence
-      libxkbcommon
-      xorg.libxkbfile
-      pango
-      stdenv.cc.cc.lib
-      systemd
-    ])
-    targetPath
-    sqltoolsserviceRpath
-  ];
-
-  fixupPhase = ''
-    fix_sqltoolsservice()
-    {
-      mv ${sqltoolsservicePath}/$1 ${sqltoolsservicePath}/$1_old
+    ];
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/share/pixmaps
+      cp ${targetPath}/resources/app/resources/linux/code.png $out/share/pixmaps/azuredatastudio.png
+
+      runHook postInstall
+    '';
+
+    # change this to azuredatastudio-insiders for insiders releases
+    edition = "azuredatastudio";
+    targetPath = "$out/${edition}";
+
+    unpackPhase = ''
+      mkdir -p ${targetPath}
+      ${gnutar}/bin/tar xf $src --strip 1 -C ${targetPath}
+    '';
+
+    sqltoolsserviceRpath = lib.makeLibraryPath [
+      stdenv.cc.cc
+      libunwind
+      libuuid
+      icu
+      openssl
+      zlib
+      curl
+    ];
+
+    # this will most likely need to be updated when azuredatastudio's version changes
+    sqltoolsservicePath = "${targetPath}/resources/app/extensions/mssql/sqltoolsservice/Linux/4.7.1.6";
+
+    rpath = lib.concatStringsSep ":" [
+      (lib.makeLibraryPath [
+        alsa-lib
+        at-spi2-atk
+        cairo
+        cups
+        dbus
+        expat
+        gdk-pixbuf
+        glib
+        gtk3
+        mesa
+        nss
+        nspr
+        libdrm
+        xorg.libX11
+        xorg.libxcb
+        xorg.libXcomposite
+        xorg.libXdamage
+        xorg.libXext
+        xorg.libXfixes
+        xorg.libXrandr
+        xorg.libxshmfence
+        libxkbcommon
+        xorg.libxkbfile
+        pango
+        stdenv.cc.cc.lib
+        systemd
+      ])
+      targetPath
+      sqltoolsserviceRpath
+    ];
+
+    fixupPhase = ''
+      fix_sqltoolsservice()
+      {
+        mv ${sqltoolsservicePath}/$1 ${sqltoolsservicePath}/$1_old
+        patchelf \
+          --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" \
+          ${sqltoolsservicePath}/$1_old
+
+        makeWrapper \
+          ${sqltoolsservicePath}/$1_old \
+          ${sqltoolsservicePath}/$1 \
+          --set LD_LIBRARY_PATH ${sqltoolsserviceRpath}
+      }
+
+      fix_sqltoolsservice MicrosoftSqlToolsServiceLayer
+      fix_sqltoolsservice MicrosoftSqlToolsCredentials
+      fix_sqltoolsservice SqlToolsResourceProviderService
+
       patchelf \
         --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" \
-        ${sqltoolsservicePath}/$1_old
+        ${targetPath}/${edition}
 
+      mkdir -p $out/bin
       makeWrapper \
-        ${sqltoolsservicePath}/$1_old \
-        ${sqltoolsservicePath}/$1 \
-        --set LD_LIBRARY_PATH ${sqltoolsserviceRpath}
-    }
-
-    fix_sqltoolsservice MicrosoftSqlToolsServiceLayer
-    fix_sqltoolsservice MicrosoftSqlToolsCredentials
-    fix_sqltoolsservice SqlToolsResourceProviderService
-
-    patchelf \
-      --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" \
-      ${targetPath}/${edition}
-
-    mkdir -p $out/bin
-    makeWrapper \
-      ${targetPath}/bin/${edition} \
-      $out/bin/azuredatastudio \
-      --set LD_LIBRARY_PATH ${rpath}
-  '';
-
-  meta = {
-    maintainers = with lib.maintainers; [ xavierzwirtz ];
-    description = "A data management tool that enables working with SQL Server, Azure SQL DB and SQL DW";
-    homepage = "https://docs.microsoft.com/en-us/sql/azure-data-studio/download-azure-data-studio";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.unfreeRedistributable;
-    platforms = [ "x86_64-linux" ];
-  };
-}
+        ${targetPath}/bin/${edition} \
+        $out/bin/azuredatastudio \
+        --set LD_LIBRARY_PATH ${rpath}
+    '';
+
+    meta = {
+      maintainers = with lib.maintainers; [xavierzwirtz];
+      description = "A data management tool that enables working with SQL Server, Azure SQL DB and SQL DW";
+      homepage = "https://docs.microsoft.com/en-us/sql/azure-data-studio/download-azure-data-studio";
+      sourceProvenance = with lib.sourceTypes; [binaryNativeCode];
+      license = lib.licenses.unfreeRedistributable;
+      platforms = ["x86_64-linux"];
+    };
+  }
