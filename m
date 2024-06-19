From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] emote: 4.0.1 -> 4.1.0
Date: Wed, 19 Jun 2024 17:02:55 +0000
Message-ID: <321075.patch.0e832817a02a@nixpkgs.nixlore.dev>
In-Reply-To: <321075@nixpkgs.nixlore.dev>
References: <321075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321075/commits/0e832817a02a7c0d9ba7bbb6ec576853bb828bcd
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/emote/package.nix | 39 ++++++++++++++++++++-----------
 1 file changed, 25 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/em/emote/package.nix b/pkgs/by-name/em/emote/package.nix
index 0b9db63b4312..1596ba256dc8 100644
--- a/pkgs/by-name/em/emote/package.nix
+++ b/pkgs/by-name/em/emote/package.nix
@@ -2,31 +2,40 @@
   lib,
   fetchFromGitHub,
   python3Packages,
+  meson,
+  ninja,
+  pkg-config,
   wrapGAppsHook3,
   gobject-introspection,
   keybinder3,
   xdotool,
+  wl-clipboard,
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "emote";
-  version = "4.0.1";
+  version = "4.1.0";
+  pyproject = false; # Built with meson
 
   src = fetchFromGitHub {
     owner = "tom-james-watson";
     repo = "Emote";
     rev = "v${version}";
-    sha256 = "sha256-+GpL4Rp0ECsxXGP9dWZbVNkH7H2GF1brDTLsB+TQY5A=";
+    hash = "sha256-c5EY1Cc3oD8EG1oTChbl10jJlNeAETQbAFGoA9Lw5PY=";
   };
 
   postPatch = ''
-    sed -i setup.py -e '/==.*/d'
-    substituteInPlace emote/config.py --replace 'os.environ.get("SNAP")' "'$out/share/emote'"
-    substituteInPlace emote/picker.py --replace 'os.environ.get("SNAP_VERSION", "dev build")' "'$version'"
-    substituteInPlace snap/gui/emote.desktop --replace "Icon=\''${SNAP}/usr/share/icons/emote.svg" "Icon=emote.svg"
+    substituteInPlace emote/picker.py \
+      --replace-fail 'os.environ.get("SNAP_VERSION", "dev build")' "'$version'"
+    substituteInPlace emote/config.py \
+      --replace-fail 'is_flatpak = os.environ.get("FLATPAK") is not None' 'is_flatpak = False' \
+      --replace-fail 'os.environ.get("SNAP")' "'$out/share/emote'"
   '';
 
   nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
     wrapGAppsHook3
     gobject-introspection
   ];
@@ -36,29 +45,31 @@ python3Packages.buildPythonApplication rec {
     keybinder3
   ];
 
-  propagatedBuildInputs = with python3Packages; [
+  dependencies = with python3Packages; [
     dbus-python.out # don't propagate dev output
     manimpango
-    pygobject3.out # not listed in setup.py, don't propagate dev output
+    pygobject3.out # don't propagate dev output
     setproctitle
   ];
 
   postInstall = ''
-    install -D snap/gui/emote.desktop $out/share/applications/emote.desktop
-    install -D snap/gui/emote.svg $out/share/pixmaps/emote.svg
-    install -D -t $out/share/emote/static static/{emojis.csv,logo.svg,style.css}
+    rm $out/share/emote/emote/{emote.in,meson.build}
+    rm $out/share/emote/static/{meson.build,com.tomjwatson.Emote.desktop,prepare-launch}
   '';
 
   dontWrapGApps = true;
   preFixup = ''
     makeWrapperArgs+=(
       "''${gappsWrapperArgs[@]}"
-      --prefix PATH : ${lib.makeBinPath [ xdotool ]}
+      --prefix PATH : ${
+        lib.makeBinPath [
+          xdotool
+          wl-clipboard
+        ]
+      }
     )
   '';
 
-  doCheck = false;
-
   meta = with lib; {
     description = "Modern emoji picker for Linux";
     mainProgram = "emote";
