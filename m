From: "Claudio Bley" <claudio.bley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yubikey-manager-qt: remove
Date: Mon, 18 Nov 2024 20:16:59 +0000
Message-ID: <357071.patch.aa43bcc25fdb@nixpkgs.nixlore.dev>
In-Reply-To: <357071@nixpkgs.nixlore.dev>
References: <357071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357071/commits/aa43bcc25fdbaaf89383d2b0e77e6460d7137ec8
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was broken and is no longer actively developed.
---
 .../manual/release-notes/rl-2411.section.md   |  2 +
 .../tools/misc/yubikey-manager-qt/default.nix | 86 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 -
 4 files changed, 3 insertions(+), 88 deletions(-)
 delete mode 100644 pkgs/tools/misc/yubikey-manager-qt/default.nix

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index 335618dbc48d..863194960c31 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -715,6 +715,8 @@
 - `python3Packages.nose` has been removed, as it has been deprecated and unmaintained for almost a decade and does not work on Python 3.12.
   Please switch to `pytest` or another test runner/framework.
 
+- `yubikey-manager-qt` has been removed, as it was broken and is no longer under active development. Please use `yubioath-flutter instead.
+
 ## Other Notable Changes {#sec-release-24.11-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/pkgs/tools/misc/yubikey-manager-qt/default.nix b/pkgs/tools/misc/yubikey-manager-qt/default.nix
deleted file mode 100644
index ce0d06bb089a..000000000000
--- a/pkgs/tools/misc/yubikey-manager-qt/default.nix
+++ /dev/null
@@ -1,86 +0,0 @@
-{ lib
-, mkDerivation
-, fetchurl
-, imagemagick
-, pcsclite
-, pyotherside
-, python3
-, qmake
-, qtbase
-, qtgraphicaleffects
-, qtquickcontrols2
-, yubikey-manager
-, yubikey-personalization
-}:
-
-mkDerivation rec {
-  pname = "yubikey-manager-qt";
-  version = "1.2.5";
-
-  src = fetchurl {
-    url = "https://developers.yubico.com/yubikey-manager-qt/Releases/yubikey-manager-qt-${version}.tar.gz";
-    hash = "sha256-6bKeR3UX2DhXGcKJ1bxvT1aLTgCfc+aNo6ckE89NV+I=";
-  };
-
-  nativeBuildInputs = [
-    python3.pkgs.wrapPython
-    qmake
-    imagemagick
-  ];
-
-  postPatch = ''
-    substituteInPlace ykman-gui/deployment.pri --replace '/usr/bin' "$out/bin"
-  '';
-
-  buildInputs = [
-    pyotherside
-    python3
-    qtbase
-    qtgraphicaleffects
-    qtquickcontrols2
-  ];
-
-  pythonPath = [
-    (yubikey-manager.override { python3Packages = python3.pkgs; })
-  ];
-
-  postInstall = ''
-    # Desktop files
-    install -D -m0644 resources/ykman-gui.desktop "$out/share/applications/ykman-gui.desktop"
-    substituteInPlace "$out/share/applications/ykman-gui.desktop" \
-      --replace Exec=ykman-gui "Exec=$out/bin/ykman-gui"
-
-    # Icons
-    install -Dt $out/share/ykman-gui/icons resources/icons/*.{icns,ico}
-    install -D -m0644 resources/icons/ykman.png "$out/share/icons/hicolor/128x128/apps/ykman.png"
-    ln -s -- "$out/share/icons/hicolor/128x128/apps/ykman.png" "$out/share/icons/hicolor/128x128/apps/ykman-gui.png"
-    for SIZE in 16 24 32 48 64 96; do
-      # set modify/create for reproducible builds
-      convert -scale ''${SIZE} +set date:create +set date:modify \
-        resources/icons/ykman.png ykman.png
-
-      imageFolder="$out/share/icons/hicolor/''${SIZE}x''${SIZE}/apps"
-      install -D -m0644 ykman.png "$imageFolder/ykman.png"
-      ln -s -- "$imageFolder/ykman.png" "$imageFolder/ykman-gui.png"
-    done
-    unset SIZE imageFolder
-  '';
-
-  qtWrapperArgs = [
-    "--prefix" "LD_LIBRARY_PATH" ":" (lib.makeLibraryPath [ pcsclite yubikey-personalization ])
-  ];
-
-  preFixup = ''
-    buildPythonPath "$pythonPath"
-    qtWrapperArgs+=(--prefix PYTHONPATH : "$program_PYTHONPATH")
-  '';
-
-  meta = with lib; {
-    description = "Cross-platform application for configuring any YubiKey over all USB interfaces";
-    homepage = "https://developers.yubico.com/yubikey-manager-qt/";
-    license = licenses.bsd2;
-    maintainers = [ maintainers.cbley ];
-    mainProgram = "ykman-gui";
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index b3369ae32820..76b3211dfaf1 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1343,6 +1343,7 @@ mapAliases {
   yi = throw "'yi' has been removed, as it was broken and unmaintained"; # added 2024-05-09
   youtrack_2022_3 = throw "'youtrack_2022_3' has been removed as it was deprecated. Please update to the 'youtrack' package."; # Added 2024-10-17
   yrd = throw "'yrd' has been removed, as it was broken and unmaintained"; # added 2024-05-27
+  yubikey-manager-qt = throw "'yubikey-manager-qt' has been removed, use 'yubioath-flutter' instead"; # Added 2024-11-11
 
   ### Z ###
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 15d61c44a95e..13601074df5a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11360,8 +11360,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) CoreServices SystemConfiguration;
   };
 
-  yubikey-manager-qt = libsForQt5.callPackage ../tools/misc/yubikey-manager-qt { };
-
   yubikey-personalization-gui = libsForQt5.callPackage ../tools/misc/yubikey-personalization-gui { };
 
   zlib = callPackage ../development/libraries/zlib {
