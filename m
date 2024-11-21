From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] softmaker-freeoffice: 2021 -> 2024
Date: Thu, 21 Nov 2024 16:29:29 +0000
Message-ID: <357933.patch.a4200a3de5a3@nixpkgs.nixlore.dev>
In-Reply-To: <357933@nixpkgs.nixlore.dev>
References: <357933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357933/commits/a4200a3de5a36f027c2c61f078e1197427cfa5dd
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../so/softmaker-freeoffice/package.nix       | 259 ++++++++++++++++++
 pkgs/by-name/so/softmaker/desktop_items.nix   |  96 -------
 pkgs/by-name/so/softmaker/freeoffice.nix      |  27 --
 pkgs/by-name/so/softmaker/generic.nix         | 130 ---------
 .../by-name/so/softmaker/softmaker_office.nix |  28 --
 5 files changed, 259 insertions(+), 281 deletions(-)
 create mode 100644 pkgs/by-name/so/softmaker-freeoffice/package.nix
 delete mode 100644 pkgs/by-name/so/softmaker/desktop_items.nix
 delete mode 100644 pkgs/by-name/so/softmaker/freeoffice.nix
 delete mode 100644 pkgs/by-name/so/softmaker/generic.nix
 delete mode 100644 pkgs/by-name/so/softmaker/softmaker_office.nix

diff --git a/pkgs/by-name/so/softmaker-freeoffice/package.nix b/pkgs/by-name/so/softmaker-freeoffice/package.nix
new file mode 100644
index 000000000000..bdd66b76c076
--- /dev/null
+++ b/pkgs/by-name/so/softmaker-freeoffice/package.nix
@@ -0,0 +1,259 @@
+{
+  lib,
+  stdenv,
+  autoPatchelfHook,
+  makeDesktopItem,
+  makeWrapper,
+  copyDesktopItems,
+  fetchurl,
+  # System libraries
+  curl,
+  libGL,
+  libX11,
+  libXext,
+  libXmu,
+  libXrandr,
+  libXrender,
+  # Runtime utilities
+  coreutils,
+  libredirect,
+  gnugrep,
+  util-linux,
+  which,
+  # Multimedia support
+  glib,
+  gst_all_1,
+}:
+
+let
+  version = "2024";
+  subVersion = "1218";
+  fullVersion = "${version}-${subVersion}";
+
+  # Common MIME types
+  mimeTypes = {
+    spreadsheet = [
+      "application/x-pmd"
+      "application/x-pmdx"
+      "application/x-pmv"
+      "application/excel"
+      "application/x-excel"
+      "application/x-ms-excel"
+      "application/x-msexcel"
+      "application/x-sylk"
+      "application/x-xls"
+      "application/xls"
+      "application/vnd.ms-excel"
+      "application/vnd.stardivision.calc"
+      "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet"
+      "application/vnd.openxmlformats-officedocument.spreadsheetml.template"
+      "application/vnd.ms-excel.sheet.macroenabled.12"
+      "application/vnd.ms-excel.template.macroEnabled.12"
+      "application/x-dif"
+      "text/spreadsheet"
+      "text/csv"
+      "application/x-prn"
+      "application/vnd.ms-excel.sheet.binary.macroenabled.12"
+    ];
+
+    presentation = [
+      "application/x-prdx"
+      "application/x-prvx"
+      "application/x-prsx"
+      "application/x-prd"
+      "application/x-prv"
+      "application/x-prs"
+      "application/ppt"
+      "application/mspowerpoint"
+      "application/vnd.ms-powerpoint"
+      "application/vnd.openxmlformats-officedocument.presentationml.presentation"
+      "application/vnd.ms-powerpoint.presentation.macroenabled.12"
+      "application/vnd.openxmlformats-officedocument.presentationml.template"
+      "application/vnd.ms-powerpoint.template.macroEnabled.12"
+      "application/vnd.ms-powerpoint.slideshow.macroenabled.12"
+      "application/vnd.openxmlformats-officedocument.presentationml.slideshow"
+    ];
+
+    document = [
+      "application/x-tmdx"
+      "application/x-tmvx"
+      "application/x-tmd"
+      "application/x-tmv"
+      "application/msword"
+      "application/vnd.ms-word"
+      "application/x-doc"
+      "text/rtf"
+      "application/rtf"
+      "application/vnd.oasis.opendocument.text"
+      "application/vnd.oasis.opendocument.text-template"
+      "application/vnd.stardivision.writer"
+      "application/vnd.sun.xml.writer"
+      "application/vnd.sun.xml.writer.template"
+      "application/vnd.openxmlformats-officedocument.wordprocessingml.document"
+      "application/vnd.ms-word.document.macroenabled.12"
+      "application/vnd.openxmlformats-officedocument.wordprocessingml.template"
+      "application/vnd.ms-word.template.macroenabled.12"
+      "application/x-pocket-word"
+      "application/x-dbf"
+      "application/msword-template"
+    ];
+  };
+
+  # Helper function for creating desktop items
+  makeOfficeDesktopItem =
+    {
+      name,
+      desktopName,
+      icon,
+      mimeTypeList,
+      startupWMClass,
+    }:
+    makeDesktopItem {
+      name = "softmaker-freeoffice-${name}";
+      desktopName = "FreeOffice ${desktopName}";
+      icon = "softmaker-freeoffice-${icon}";
+      categories = [ "Office" ];
+      exec = "softmaker-freeoffice-${name} %F";
+      tryExec = "softmaker-freeoffice-${name}";
+      mimeTypes = mimeTypeList;
+      inherit startupWMClass;
+    };
+
+  # Desktop items configuration
+  appDesktopItems = {
+    planmaker = makeOfficeDesktopItem {
+      name = "planmaker";
+      desktopName = "PlanMaker";
+      icon = "pml";
+      mimeTypeList = mimeTypes.spreadsheet;
+      startupWMClass = "pm";
+    };
+
+    presentations = makeOfficeDesktopItem {
+      name = "presentations";
+      desktopName = "Presentations";
+      icon = "prl";
+      mimeTypeList = mimeTypes.presentation;
+      startupWMClass = "pr";
+    };
+
+    textmaker = makeOfficeDesktopItem {
+      name = "textmaker";
+      desktopName = "TextMaker";
+      icon = "tml";
+      mimeTypeList = mimeTypes.document;
+      startupWMClass = "tm";
+    };
+  };
+
+  runtimePath = lib.makeBinPath [
+    coreutils
+    gnugrep
+    util-linux
+    which
+  ];
+
+in
+stdenv.mkDerivation rec {
+  pname = "softmaker-freeoffice";
+  version = fullVersion;
+
+  src = fetchurl {
+    url = "https://www.softmaker.net/down/softmaker-freeoffice-${version}-amd64.tgz";
+    hash = "sha256-uHF90gFAlLSVSX+H9d6l9ZMecI+/ynFRl2Z1n3MHeNQ=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    copyDesktopItems
+    makeWrapper
+  ];
+
+  buildInputs = [
+    # System libraries
+    curl
+    libGL
+    libX11
+    libXext
+    libXmu
+    libXrandr
+    libXrender
+    (lib.getLib stdenv.cc.cc)
+    # Multimedia support
+    glib
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+  ];
+
+  dontBuild = true;
+  dontConfigure = true;
+
+  unpackPhase = ''
+    runHook preUnpack
+    mkdir installer
+    tar -C installer -xf $src
+    mkdir ${pname}
+    tar -C ${pname} -xf installer/freeoffice2024.tar.lzma
+    runHook postUnpack
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share
+    cp -r ${pname} $out/share/${pname}
+
+    # Create wrapped binaries
+    mkdir -p $out/bin
+    for app in planmaker presentations textmaker; do
+      makeWrapper $out/share/${pname}/$app $out/bin/${pname}-$app \
+        --set LD_PRELOAD "${libredirect}/lib/libredirect.so" \
+        --set NIX_REDIRECTS "/bin/ls=${coreutils}/bin/ls" \
+        --prefix PATH : "${runtimePath}"
+    done
+
+    # Install icons
+    for size in 16 32 48 64 96 128 256 512 1024; do
+      mkdir -p "$out/share/icons/hicolor/''${size}x''${size}/apps"
+      mkdir -p "$out/share/icons/hicolor/''${size}x''${size}/mimetypes"
+
+      # Application icons
+      for app in pml prl tml; do
+        ln -s "$out/share/${pname}/icons/''${app}_$size.png" \
+          "$out/share/icons/hicolor/''${size}x''${size}/apps/${pname}-$app.png"
+      done
+
+      # Mimetype icons
+      for mimetype in pmd prd tmd; do
+        ln -s "$out/share/${pname}/icons/''${mimetype}_$size.png" \
+          "$out/share/icons/hicolor/''${size}x''${size}/mimetypes/application-x-$mimetype.png"
+      done
+    done
+
+    # Remove broken symbolic links
+    find $out -xtype l -ls -exec rm {} \;
+
+    # Install mime types
+    install -D -t $out/share/mime/packages ${pname}/mime/softmaker-freeoffice*.xml
+
+    runHook postInstall
+  '';
+
+  desktopItems = builtins.attrValues appDesktopItems;
+
+  meta = {
+    description = "Free office suite with a word processor, spreadsheet and presentation program";
+    longDescription = ''
+      SoftMaker FreeOffice is a free office suite that includes:
+      - TextMaker for word processing
+      - PlanMaker for spreadsheets
+      - Presentations for creating presentations
+      While it's free of charge, it maintains good compatibility with Microsoft Office formats.
+    '';
+    homepage = "https://www.freeoffice.com/";
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    license = lib.licenses.unfree;
+    platforms = lib.platforms.unix;
+    maintainers = [ lib.maintainers.liberodark ];
+  };
+}
diff --git a/pkgs/by-name/so/softmaker/desktop_items.nix b/pkgs/by-name/so/softmaker/desktop_items.nix
deleted file mode 100644
index a97b3f7d37b6..000000000000
--- a/pkgs/by-name/so/softmaker/desktop_items.nix
+++ /dev/null
@@ -1,96 +0,0 @@
-{ makeDesktopItem, pname, suiteName }:
-
-{
-  planmaker = makeDesktopItem {
-    name = "${pname}-planmaker";
-    desktopName = "${suiteName} PlanMaker";
-    icon = "${pname}-pml";
-    categories = [ "Office" ];
-    exec = "${pname}-planmaker %F";
-    tryExec = "${pname}-planmaker";
-    mimeTypes = [
-      "application/x-pmd"
-      "application/x-pmdx"
-      "application/x-pmv"
-      "application/excel"
-      "application/x-excel"
-      "application/x-ms-excel"
-      "application/x-msexcel"
-      "application/x-sylk"
-      "application/x-xls"
-      "application/xls"
-      "application/vnd.ms-excel"
-      "application/vnd.stardivision.calc"
-      "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet"
-      "application/vnd.openxmlformats-officedocument.spreadsheetml.template"
-      "application/vnd.ms-excel.sheet.macroenabled.12"
-      "application/vnd.ms-excel.template.macroEnabled.12"
-      "application/x-dif"
-      "text/spreadsheet"
-      "text/csv"
-      "application/x-prn"
-      "application/vnd.ms-excel.sheet.binary.macroenabled.12"
-    ];
-    startupWMClass = "pm";
-  };
-
-  presentations = makeDesktopItem {
-    name = "${pname}-presentations";
-    desktopName = "${suiteName} Presentations";
-    icon = "${pname}-prl";
-    categories = [ "Office" ];
-    exec = "${pname}-presentations %F";
-    tryExec = "${pname}-presentations";
-    mimeTypes = [
-      "application/x-prdx"
-      "application/x-prvx"
-      "application/x-prsx"
-      "application/x-prd"
-      "application/x-prv"
-      "application/x-prs"
-      "application/ppt"
-      "application/mspowerpoint"
-      "application/vnd.ms-powerpoint"
-      "application/vnd.openxmlformats-officedocument.presentationml.presentation"
-      "application/vnd.ms-powerpoint.presentation.macroenabled.12"
-      "application/vnd.openxmlformats-officedocument.presentationml.template"
-      "application/vnd.ms-powerpoint.template.macroEnabled.12"
-      "application/vnd.ms-powerpoint.slideshow.macroenabled.12"
-      "application/vnd.openxmlformats-officedocument.presentationml.slideshow"
-    ];
-    startupWMClass = "pr";
-  };
-
-  textmaker = makeDesktopItem {
-    name = "${pname}-textmaker";
-    desktopName = "${suiteName} TextMaker";
-    icon = "${pname}-tml";
-    categories = [ "Office" ];
-    exec = "${pname}-textmaker %F";
-    tryExec = "${pname}-textmaker";
-    mimeTypes = [
-      "application/x-tmdx"
-      "application/x-tmvx"
-      "application/x-tmd"
-      "application/x-tmv"
-      "application/msword"
-      "application/vnd.ms-word"
-      "application/x-doc"
-      "text/rtf"
-      "application/rtf"
-      "application/vnd.oasis.opendocument.text"
-      "application/vnd.oasis.opendocument.text-template"
-      "application/vnd.stardivision.writer"
-      "application/vnd.sun.xml.writer"
-      "application/vnd.sun.xml.writer.template"
-      "application/vnd.openxmlformats-officedocument.wordprocessingml.document"
-      "application/vnd.ms-word.document.macroenabled.12"
-      "application/vnd.openxmlformats-officedocument.wordprocessingml.template"
-      "application/vnd.ms-word.template.macroenabled.12"
-      "application/x-pocket-word"
-      "application/x-dbf"
-      "application/msword-template"
-    ];
-    startupWMClass = "tm";
-  };
-}
diff --git a/pkgs/by-name/so/softmaker/freeoffice.nix b/pkgs/by-name/so/softmaker/freeoffice.nix
deleted file mode 100644
index 4e731de72d18..000000000000
--- a/pkgs/by-name/so/softmaker/freeoffice.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ callPackage
-, fetchurl
-
-  # This is a bit unusual, but makes version and hash easily
-  # overridable. This is useful when the upstream archive was replaced
-  # and nixpkgs is not in sync yet.
-, officeVersion ? {
-  version = "1054";
-  edition = "2021";
-  hash = "sha256-dqmJUm0Qi1/GzGrI4OCHo1LwQ5KxMwZZw5EsYTMF6XU=";
-}
-
-, ... } @ args:
-
-callPackage ./generic.nix (args // rec {
-  inherit (officeVersion) version edition;
-
-  pname = "freeoffice";
-  suiteName = "FreeOffice";
-
-  src = fetchurl {
-    inherit (officeVersion) hash;
-    url = "https://www.softmaker.net/down/softmaker-freeoffice-${edition}-${version}-amd64.tgz";
-  };
-
-  archive = "freeoffice${edition}.tar.lzma";
-})
diff --git a/pkgs/by-name/so/softmaker/generic.nix b/pkgs/by-name/so/softmaker/generic.nix
deleted file mode 100644
index ab47d26f9862..000000000000
--- a/pkgs/by-name/so/softmaker/generic.nix
+++ /dev/null
@@ -1,130 +0,0 @@
-{ lib, stdenv, autoPatchelfHook, makeDesktopItem, makeWrapper, copyDesktopItems
-
-  # Dynamic Libraries
-, curl, libGL, libX11, libXext, libXmu, libXrandr, libXrender
-
-  # For fixing up execution of /bin/ls, which is necessary for
-  # product unlocking.
-, coreutils, libredirect
-
-  # Extra utilities used by the SoftMaker applications.
-, gnugrep, util-linux, which
-
-, pname, version, edition, suiteName, src, archive
-
-, ...
-}:
-
-let
-  desktopItems = import ./desktop_items.nix {
-    inherit makeDesktopItem pname suiteName;
-  };
-  shortEdition = builtins.substring 2 2 edition;
-in stdenv.mkDerivation {
-  inherit pname src;
-
-  version = "${edition}.${version}";
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-    copyDesktopItems
-    makeWrapper
-  ];
-
-  buildInputs = [
-    curl
-    libGL
-    libX11
-    libXext
-    libXmu
-    libXrandr
-    libXrender
-    (lib.getLib stdenv.cc.cc)
-  ];
-
-  dontBuild = true;
-  dontConfigure = true;
-
-  unpackPhase = ''
-    runHook preUnpack
-
-    mkdir installer
-    tar -C installer -xf ${src}
-    mkdir ${pname}
-    tar -C ${pname} -xf installer/${archive}
-
-    runHook postUnpack
-  '';
-
-  installPhase = let
-    # SoftMaker/FreeOffice collects some system information upon
-    # unlocking the product. But in doing so, it attempts to execute
-    # /bin/ls. If the execve syscall fails, the whole unlock
-    # procedure fails. This works around that by rewriting /bin/ls
-    # to the proper path.
-    #
-    # In addition, it expects some common utilities (which, whereis)
-    # to be in the path.
-    #
-    # SoftMaker Office restarts itself upon some operations, such
-    # changing the theme and unlocking. Unfortunately, we do not
-    # have control over its environment then and it will fail
-    # with an error.
-    extraWrapperArgs = ''
-      --set LD_PRELOAD "${libredirect}/lib/libredirect.so" \
-      --set NIX_REDIRECTS "/bin/ls=${coreutils}/bin/ls" \
-      --prefix PATH : "${lib.makeBinPath [ coreutils gnugrep util-linux which ]}"
-    '';
-  in ''
-    runHook preInstall
-
-    mkdir -p $out/share
-    cp -r ${pname} $out/share/${pname}${edition}
-
-    # Wrap rather than symlinking, so that the programs can determine
-    # their resource path.
-    mkdir -p $out/bin
-    makeWrapper $out/share/${pname}${edition}/planmaker $out/bin/${pname}-planmaker \
-      ${extraWrapperArgs}
-    makeWrapper $out/share/${pname}${edition}/presentations $out/bin/${pname}-presentations \
-      ${extraWrapperArgs}
-    makeWrapper $out/share/${pname}${edition}/textmaker $out/bin/${pname}-textmaker \
-      ${extraWrapperArgs}
-
-    for size in 16 32 48 64 96 128 256 512 1024; do
-      mkdir -p $out/share/icons/hicolor/''${size}x''${size}/apps
-
-      for app in pml prl tml; do
-        ln -s $out/share/${pname}${edition}/icons/''${app}_''${size}.png \
-          $out/share/icons/hicolor/''${size}x''${size}/apps/${pname}-''${app}.png
-      done
-
-      mkdir -p $out/share/icons/hicolor/''${size}x''${size}/mimetypes
-
-      for mimetype in pmd prd tmd; do
-        ln -s $out/share/${pname}${edition}/icons/''${mimetype}_''${size}.png \
-          $out/share/icons/hicolor/''${size}x''${size}/mimetypes/application-x-''${mimetype}.png
-      done
-    done
-
-    # freeoffice 973 misses the 96x96 application icons, giving broken symbolic links
-    # remove broken symbolic links
-    find $out -xtype l -ls -exec rm {} \;
-
-    # Add mime types
-    install -D -t $out/share/mime/packages ${pname}/mime/softmaker-*office*${shortEdition}.xml
-
-    runHook postInstall
-  '';
-
-  desktopItems = builtins.attrValues desktopItems;
-
-  meta = with lib; {
-    description = "Office suite with a word processor, spreadsheet and presentation program";
-    homepage = "https://www.softmaker.com/";
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    license = licenses.unfree;
-    maintainers = [ ];
-    platforms = [ "x86_64-linux" ];
-  };
-}
diff --git a/pkgs/by-name/so/softmaker/softmaker_office.nix b/pkgs/by-name/so/softmaker/softmaker_office.nix
deleted file mode 100644
index 68f92c74a87c..000000000000
--- a/pkgs/by-name/so/softmaker/softmaker_office.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ callPackage
-, fetchurl
-
-  # This is a bit unusual, but makes version and hash easily
-  # overridable. This is useful when people have an older version of
-  # Softmaker Office or when the upstream archive was replaced and
-  # nixpkgs is not in sync yet.
-, officeVersion ? {
-  version = "1032";
-  edition = "2021";
-  hash = "sha256-LchSqLVBdkmWJQ8hCEvtwRPgIUSDE0URKPzCkEexGbc=";
-}
-
-, ... } @ args:
-
-callPackage ./generic.nix (args // rec {
-  inherit (officeVersion) version edition;
-
-  pname = "softmaker-office";
-  suiteName = "SoftMaker Office";
-
-  src = fetchurl {
-    inherit (officeVersion) hash;
-    url = "https://www.softmaker.net/down/softmaker-office-${edition}-${version}-amd64.tgz";
-  };
-
-  archive = "office${edition}.tar.lzma";
-})
