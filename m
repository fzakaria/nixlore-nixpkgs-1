From: "luftmensch-luftmensch" <valentinobocchetti59@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] zettlr: 3.4.4 -> 3.6.0
Date: Fri, 06 Jun 2025 20:50:14 +0000
Message-ID: <414585.patch.aeaad1ef9c69@nixpkgs.nixlore.dev>
In-Reply-To: <414585@nixpkgs.nixlore.dev>
References: <414585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414585/commits/aeaad1ef9c6993d7cf59a9a4840b71d0c6e70c54
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/zettlr/default.nix |  8 ----
 pkgs/applications/misc/zettlr/generic.nix | 48 ----------------------
 pkgs/by-name/ze/zettlr/package.nix        | 50 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 -
 4 files changed, 50 insertions(+), 58 deletions(-)
 delete mode 100644 pkgs/applications/misc/zettlr/default.nix
 delete mode 100644 pkgs/applications/misc/zettlr/generic.nix
 create mode 100644 pkgs/by-name/ze/zettlr/package.nix

diff --git a/pkgs/applications/misc/zettlr/default.nix b/pkgs/applications/misc/zettlr/default.nix
deleted file mode 100644
index 1fdbe190ce82..000000000000
--- a/pkgs/applications/misc/zettlr/default.nix
+++ /dev/null
@@ -1,8 +0,0 @@
-{ callPackage }:
-
-builtins.mapAttrs (pname: attrs: callPackage ./generic.nix (attrs // { inherit pname; })) {
-  zettlr = {
-    version = "3.4.4";
-    hash = "sha256-ApgmHl9WoAmWl03tqv01D0W8orja25f7KZUFLhlZloQ=";
-  };
-}
diff --git a/pkgs/applications/misc/zettlr/generic.nix b/pkgs/applications/misc/zettlr/generic.nix
deleted file mode 100644
index 76c4cf9c7463..000000000000
--- a/pkgs/applications/misc/zettlr/generic.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  pname,
-  version,
-  hash,
-  appimageTools,
-  lib,
-  fetchurl,
-  makeWrapper,
-}:
-
-# Based on https://gist.github.com/msteen/96cb7df66a359b827497c5269ccbbf94 and joplin-desktop nixpkgs.
-let
-  src = fetchurl {
-    url = "https://github.com/Zettlr/Zettlr/releases/download/v${version}/Zettlr-${version}-x86_64.appimage";
-    inherit hash;
-  };
-  appimageContents = appimageTools.extractType2 {
-    inherit pname version src;
-  };
-in
-appimageTools.wrapType2 rec {
-  inherit pname version src;
-
-  extraPkgs = pkgs: [
-    pkgs.texliveMedium
-    pkgs.pandoc
-  ];
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  extraInstallCommands = ''
-    wrapProgram $out/bin/zettlr \
-      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
-    install -m 444 -D ${appimageContents}/Zettlr.desktop $out/share/applications/Zettlr.desktop
-    install -m 444 -D ${appimageContents}/Zettlr.png $out/share/icons/hicolor/512x512/apps/Zettlr.png
-    substituteInPlace $out/share/applications/Zettlr.desktop \
-      --replace-fail 'Exec=AppRun' 'Exec=${pname}'
-  '';
-
-  meta = {
-    description = "Markdown editor for writing academic texts and taking notes";
-    homepage = "https://www.zettlr.com";
-    platforms = [ "x86_64-linux" ];
-    license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ tfmoraes ];
-    mainProgram = "zettlr";
-  };
-}
diff --git a/pkgs/by-name/ze/zettlr/package.nix b/pkgs/by-name/ze/zettlr/package.nix
new file mode 100644
index 000000000000..866023fb72e2
--- /dev/null
+++ b/pkgs/by-name/ze/zettlr/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  fetchurl,
+  makeWrapper,
+  appimageTools,
+}:
+
+let
+  pname = "zettlr";
+  version = "3.6.0";
+
+  src = fetchurl {
+    url = "https://github.com/Zettlr/Zettlr/releases/download/v${version}/Zettlr-${version}-x86_64.appimage";
+    hash = "sha256-GBonCg+El7ppnxYwBZr12/ZqGKwjBMD/rXTFp4LhEbg=";
+  };
+
+  appimageContents = appimageTools.extractType2 {
+    inherit pname version src;
+  };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  extraPkgs = pkgs: [
+    pkgs.texliveMedium
+    pkgs.pandoc
+  ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  extraInstallCommands = ''
+    wrapProgram $out/bin/zettlr \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
+    install -m 444 -D ${appimageContents}/Zettlr.desktop $out/share/applications/Zettlr.desktop
+    install -m 444 -D ${appimageContents}/Zettlr.png $out/share/icons/hicolor/512x512/apps/Zettlr.png
+    substituteInPlace $out/share/applications/Zettlr.desktop \
+      --replace-fail 'Exec=AppRun' 'Exec=${pname}'
+  '';
+
+  meta = {
+    description = "Markdown editor for writing academic texts and taking notes";
+    homepage = "https://www.zettlr.com";
+    changelog = "https://github.com/Zettlr/Zettlr/releases";
+    platforms = [ "x86_64-linux" ];
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ tfmoraes ];
+    mainProgram = "zettlr";
+    sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1e6ab89bae56..c28e27654a67 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16856,8 +16856,6 @@ with pkgs;
 
   gpio-utils = callPackage ../os-specific/linux/kernel/gpio-utils.nix { };
 
-  inherit (callPackage ../applications/misc/zettlr { }) zettlr;
-
   zrythm = callPackage ../applications/audio/zrythm {
     inherit (plasma5Packages) breeze-icons;
   };
