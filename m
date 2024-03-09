From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] catppuccin-kde: Do not patch install script
Date: Sat, 09 Mar 2024 14:23:01 +0000
Message-ID: <294507.patch.f91d3cc5c4b7@nixpkgs.nixlore.dev>
In-Reply-To: <294507@nixpkgs.nixlore.dev>
References: <294507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294507/commits/f91d3cc5c4b7d9800ab64e9ec6b2a69ee0d5d126
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/catppuccin-kde/color.sh    | 61 --------------
 pkgs/data/themes/catppuccin-kde/default.nix | 92 ++++++++++++++++-----
 2 files changed, 73 insertions(+), 80 deletions(-)
 delete mode 100755 pkgs/data/themes/catppuccin-kde/color.sh

diff --git a/pkgs/data/themes/catppuccin-kde/color.sh b/pkgs/data/themes/catppuccin-kde/color.sh
deleted file mode 100755
index 6d3976a0e1ee..000000000000
--- a/pkgs/data/themes/catppuccin-kde/color.sh
+++ /dev/null
@@ -1,61 +0,0 @@
-echo $FLAVOUR $ACCENT $WINDECSTYLE
-
-FLAVOURNAME=${FLAVOUR^}
-ACCENTNAME=${ACCENT^}
-WINDECSTYLENAME=${WINDECSTYLE^}
-
-if [[ $FLAVOURNAME == "Mocha" ]]; then
-    FLAVOUR="1";
-elif [[ $FLAVOURNAME == "Macchiato" ]]; then
-    FLAVOUR="2";
-elif [[ $FLAVOURNAME == "Frappe" ]]; then
-    FLAVOUR="3";
-elif [[ $FLAVOURNAME == "Latte" ]]; then
-    FLAVOUR="4";
-fi
-if [[ $FLAVOURNAME == "Mocha" ]]; then
-    FLAVOUR="1";
-elif [[ $FLAVOURNAME == "Macchiato" ]]; then
-    FLAVOUR="2";
-elif [[ $FLAVOURNAME == "Frappe" ]]; then
-    FLAVOUR="3";
-elif [[ $FLAVOURNAME == "Latte" ]]; then
-    FLAVOUR="4";
-fi
-
-
-if [[ $ACCENTNAME == "Rosewater" ]]; then
-    ACCENT="1"
-elif [[ $ACCENTNAME == "Flamingo" ]]; then
-    ACCENT="2"
-elif [[ $ACCENTNAME == "Pink" ]]; then
-    ACCENT="3"
-elif [[ $ACCENTNAME == "Mauve" ]]; then
-    ACCENT="4"
-elif [[ $ACCENTNAME == "Red" ]]; then
-    ACCENT="5"
-elif [[ $ACCENTNAME == "Maroon" ]]; then
-    ACCENT="6"
-elif [[ $ACCENTNAME == "Peach" ]]; then
-    ACCENT="7"
-elif [[ $ACCENTNAME == "Yellow" ]]; then
-    ACCENT="8"
-elif [[ $ACCENTNAME == "Green" ]]; then
-    ACCENT="9"
-elif [[ $ACCENTNAME == "Teal" ]]; then
-    ACCENT="10"
-elif [[ $ACCENTNAME == "Sky" ]]; then
-    ACCENT="11"
-elif [[ $ACCENTNAME == "Sapphire" ]]; then
-    ACCENT="12"
-elif [[ $ACCENTNAME == "Blue" ]]; then
-    ACCENT="13"
-elif [[ $ACCENTNAME == "Lavender" ]]; then
-    ACCENT="14"
-fi
-
-if [[ $WINDECSTYLENAME == "Modern" ]]; then
-    WINDECSTYLE=1
-elif [[ $WINDECSTYLENAME == "Classic" ]]; then
-    WINDECSTYLE=2
-fi
diff --git a/pkgs/data/themes/catppuccin-kde/default.nix b/pkgs/data/themes/catppuccin-kde/default.nix
index 2426203d0138..1472d76a33d7 100644
--- a/pkgs/data/themes/catppuccin-kde/default.nix
+++ b/pkgs/data/themes/catppuccin-kde/default.nix
@@ -2,23 +2,51 @@
 , stdenvNoCC
 , fetchFromGitHub
 , fetchpatch
+, writeShellApplication
+, gnutar
 , flavour ? "frappe"
 , accent ? "blue"
 , winDecStyle ? "modern"
 }:
 
 let
-  validFlavours = [ "mocha" "macchiato" "frappe" "latte" ];
-  validAccents = [ "rosewater" "flamingo" "pink" "mauve" "red" "maroon" "peach" "yellow" "green" "teal" "sky" "sapphire" "blue" "lavender" ];
-  validWinDecStyles = [ "modern" "classic" ];
+  # The ordering of these options is important; they must match the indicies in
+  # the installation script.
+  #
+  # https://github.com/catppuccin/kde/blob/main/install.sh
+  indicies = builtins.mapAttrs (_: values: builtins.listToAttrs (lib.imap1 (lib.flip lib.nameValuePair) values)) {
+    flavour = [
+      "mocha"
+      "macchiato"
+      "frappe"
+      "latte"
+    ];
+    accent = [
+      "rosewater"
+      "flamingo"
+      "pink"
+      "mauve"
+      "red"
+      "maroon"
+      "peach"
+      "yellow"
+      "green"
+      "teal"
+      "sky"
+      "sapphire"
+      "blue"
+      "lavender"
+    ];
+    winDecStyle = [
+      "modern"
+      "classic"
+    ];
+  };
 
-  colorScript = ./color.sh;
+  options = builtins.mapAttrs
+    (option: value: (indicies.${option}).${value} or (builtins.throw "Invalid ${option} ${value}, valid ${option}s are: ${builtins.concatStringsSep ", " (builtins.attrNames indicies.${option})}"))
+    { inherit flavour accent winDecStyle; };
 in
-
-  lib.throwIfNot (builtins.elem accent validAccents) "Invalid accent ${accent}, valid accents are ${toString validAccents}"
-  lib.throwIfNot (builtins.elem flavour validFlavours) "Invalid flavour ${flavour}, valid flavours are ${toString validFlavours}"
-  lib.throwIfNot (builtins.elem winDecStyle validWinDecStyles) "Invalid window decoration style ${winDecStyle}, valid styles are ${toString validWinDecStyles}"
-
 stdenvNoCC.mkDerivation rec {
   pname = "kde";
   version = "0.2.4";
@@ -30,22 +58,48 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-w77lzeSisx/PPxctMJKIdRJenq0s8HwR8gLmgNh4SH8=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/michaelBelsanti/catppuccin-kde/commit/81a8edb3c24bd6af896c92b5051e09af97d69c51.patch";
-      hash = "sha256-cb4/dQ52T+H8UqXEgExblmnMfxwO0Y1BrjMCay/EAkI=";
+  nativeBuildInputs = [
+    # Stub out tools for interactivity.
+    (writeShellApplication { name = "sleep"; text = ""; })
+    (writeShellApplication { name = "clear"; text = ""; })
+    (writeShellApplication { name = "lookandfeeltool"; text = ""; })
+
+    # As Plasma is not available in the build environment, do not dynamically
+    # install packages.
+    #
+    # kpackagetool5 is only used by the install script to install the global theme.
+    (writeShellApplication {
+      name = "kpackagetool5";
+      runtimeInputs = [ gnutar ];
+      text = ''
+        mkdir -p "''${XDG_DATA_HOME:-$HOME/.local/share}/plasma/look-and-feel"
+        tar xf "$2" -C "''${XDG_DATA_HOME:-$HOME/.local/share}/plasma/look-and-feel"
+      '';
     })
+    (writeShellApplication { name = "kpackagetool6"; text = ''kpackagetool5 "$@"''; })
   ];
 
+  postPatch = ''
+    patchShebangs .
+
+    substituteInPlace install.sh \
+      --replace-warn '$CONFIRMATION' Y \
+      --replace-warn '  InstallCursor' ""
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    mkdir -p .local
+    HOME="$PWD" ./install.sh '${toString options.flavour}' '${toString options.accent}' '${toString options.winDecStyle}'
+
+    runHook postBuild
+  '';
+
   installPhase = ''
     runHook preInstall
-    patchShebangs .
 
-    WINDECSTYLE='${winDecStyle}'
-    FLAVOUR='${flavour}'
-    ACCENT='${accent}'
-    source '${colorScript}'
-    ./install.sh "$FLAVOUR" "$ACCENT" "$WINDECSTYLE"
+    mv .local "$out"
 
     runHook postInstall
   '';
