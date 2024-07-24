From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] winbox: refactor, fix broken build, 3.40 -> 3.41
Date: Wed, 24 Jul 2024 10:41:09 +0000
Message-ID: <329626.patch.34a0828538b6@nixpkgs.nixlore.dev>
In-Reply-To: <329626@nixpkgs.nixlore.dev>
References: <329626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329626/commits/34a0828538b6a8abb982d456fe50295b2729800b
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/winbox/default.nix | 116 ++++++++++++++--------------
 1 file changed, 60 insertions(+), 56 deletions(-)

diff --git a/pkgs/tools/admin/winbox/default.nix b/pkgs/tools/admin/winbox/default.nix
index 874e9b40d6b7..da1736889db3 100644
--- a/pkgs/tools/admin/winbox/default.nix
+++ b/pkgs/tools/admin/winbox/default.nix
@@ -1,73 +1,77 @@
-{ lib
-, fetchurl
-, makeDesktopItem
-, symlinkJoin
-, writeShellScriptBin
-, wine
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  copyDesktopItems,
+  makeDesktopItem,
+  makeBinaryWrapper,
+  wine,
 }:
 
 let
-  inherit (lib) last splitString;
-
-  pname = "winbox";
-  version = "3.40";
-  name = "${pname}-${version}";
-
-  executable = fetchurl (if (wine.meta.mainProgram == "wine64") then {
-    url = "https://download.mikrotik.com/routeros/winbox/${version}/winbox64.exe";
-    sha256 = "1dxny1qmq4pmdn40j9zk461p3qwwjin5d18ajhczrnqrcr2v1xwi";
-  } else {
-    url = "https://download.mikrotik.com/routeros/winbox/${version}/winbox.exe";
-    sha256 = "11vmdkwi38y7wkdkgsqpfs4l2bdaj9yg6c8wlgfzp91227gjn5li";
-  });
-
-  # This is from the winbox AUR package:
-  # https://aur.archlinux.org/cgit/aur.git/tree/winbox64?h=winbox64&id=8edd93792af84e87592e8645ca09e9795931e60e
-  wrapper = writeShellScriptBin pname ''
-    export WINEPREFIX="''${WINBOX_HOME:-"''${XDG_DATA_HOME:-"''${HOME}/.local/share"}/winbox"}/wine"
-    export WINEDLLOVERRIDES="mscoree=" # disable mono
-    export WINEDEBUG=-all
-    if [ ! -d "$WINEPREFIX" ] ; then
-      mkdir -p "$WINEPREFIX"
-      ${wine}/bin/wineboot -u
-    fi
-
-    ${wine}/bin/${wine.meta.mainProgram} ${executable} "$@"
-  '';
-
-  desktopItem = makeDesktopItem {
-    name = pname;
-    desktopName = "Winbox";
-    comment = "GUI administration for Mikrotik RouterOS";
-    exec = pname;
-    icon = pname;
-    categories = [ "Utility" ];
-    startupWMClass = last (splitString "/" executable);
-  };
-
   # The icon is also from the winbox AUR package (see above).
   icon = fetchurl {
     name = "winbox.png";
     url = "https://aur.archlinux.org/cgit/aur.git/plain/winbox.png?h=winbox";
-    sha256 = "sha256-YD6u2N+1thRnEsXO6AHm138fRda9XEtUX5+EGTg004A=";
+    hash = "sha256-YD6u2N+1thRnEsXO6AHm138fRda9XEtUX5+EGTg004A=";
   };
 in
-symlinkJoin {
-  inherit name pname version;
-  paths = [ wrapper desktopItem ];
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "winbox";
+  version = "3.41";
+
+  src = fetchurl (
+    if (wine.meta.mainProgram == "wine64") then
+      {
+        url = "https://download.mikrotik.com/routeros/winbox/${finalAttrs.version}/winbox64.exe";
+        hash = "sha256-i8Ps8fNZUmAOyxo4DDjIjp1jwIGjIgT9CU1YgjAHC/Y=";
+      }
+    else
+      {
+        url = "https://download.mikrotik.com/routeros/winbox/${finalAttrs.version}/winbox.exe";
+        hash = "sha256-NypSEC5YKpqldlkSIRFtWVD4xJZcjGcfjnphSg70wmE=";
+      }
+  );
+
+  dontUnpack = true;
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+    copyDesktopItems
+  ];
+
+  installPhase = ''
+    runHook preInstall
 
-  postBuild = ''
-    mkdir -p "$out/share/pixmaps"
-    ln -s "${icon}" "$out/share/pixmaps/${pname}.png"
+    mkdir -p $out/{bin,libexec,share/pixmaps}
+
+    ln -s "${icon}" "$out/share/pixmaps/winbox.png"
+
+    makeWrapper ${lib.getExe wine} $out/bin/winbox \
+      --add-flags $src
+
+    runHook postInstall
   '';
 
-  meta = with lib; {
+  desktopItems = [
+    (makeDesktopItem {
+      name = "winbox";
+      desktopName = "Winbox";
+      comment = "GUI administration for Mikrotik RouterOS";
+      exec = "winbox";
+      icon = "winbox";
+      categories = [ "Utility" ];
+    })
+  ];
+
+  meta = {
     description = "Graphical configuration utility for RouterOS-based devices";
     homepage = "https://mikrotik.com";
     downloadPage = "https://mikrotik.com/download";
     changelog = "https://wiki.mikrotik.com/wiki/Winbox_changelog";
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    license = licenses.unfree;
-    maintainers = with maintainers; [ yrd ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    mainProgram = "winbox";
+    maintainers = with lib.maintainers; [ yrd ];
   };
-}
+})
