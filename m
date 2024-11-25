From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] audacious: move to pkgs/by-name
Date: Mon, 25 Nov 2024 17:31:20 +0000
Message-ID: <359063.patch.d0b8e7beace0@nixpkgs.nixlore.dev>
In-Reply-To: <359063@nixpkgs.nixlore.dev>
References: <359063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359063/commits/d0b8e7beace045d198d85481ab06d0abbe3a1cca
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/audacious/default.nix | 68 -------------------
 pkgs/by-name/au/audacious-bare/package.nix    | 66 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  3 +-
 3 files changed, 67 insertions(+), 70 deletions(-)
 delete mode 100644 pkgs/applications/audio/audacious/default.nix
 create mode 100644 pkgs/by-name/au/audacious-bare/package.nix

diff --git a/pkgs/applications/audio/audacious/default.nix b/pkgs/applications/audio/audacious/default.nix
deleted file mode 100644
index 953569575b20..000000000000
--- a/pkgs/applications/audio/audacious/default.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  lib,
-  stdenv,
-  audacious-plugins,
-  fetchFromGitHub,
-  meson,
-  ninja,
-  pkg-config,
-  qtbase,
-  qtsvg,
-  qtwayland,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "audacious";
-  version = "4.4.2";
-
-  src = fetchFromGitHub {
-    owner = "audacious-media-player";
-    repo = "audacious";
-    rev = "${pname}-${version}";
-    hash = "sha256-Vh39uY15Pj2TbPk8gU55YykhFf5ytSUxN2gJ0VlC3tQ=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qtbase
-    qtsvg
-    qtwayland
-  ];
-
-  mesonFlags = [
-    "-Dgtk=false"
-    "-Dbuildstamp=NixOS"
-  ];
-
-  postInstall = lib.optionalString (audacious-plugins != null) ''
-    ln -s ${audacious-plugins}/lib/audacious $out/lib
-    ln -s ${audacious-plugins}/share/audacious/Skins $out/share/audacious/
-  '';
-
-  meta = {
-    description = "Lightweight and versatile audio player";
-    homepage = "https://audacious-media-player.org";
-    downloadPage = "https://github.com/audacious-media-player/audacious";
-    mainProgram = "audacious";
-    maintainers = with lib.maintainers; [
-      ramkromberg
-      ttuegel
-      thiagokokada
-    ];
-    platforms = lib.platforms.linux;
-    license = with lib.licenses; [
-      bsd2
-      bsd3 # https://github.com/audacious-media-player/audacious/blob/master/COPYING
-      gpl2
-      gpl3
-      lgpl2Plus # http://redmine.audacious-media-player.org/issues/46
-    ];
-  };
-}
diff --git a/pkgs/by-name/au/audacious-bare/package.nix b/pkgs/by-name/au/audacious-bare/package.nix
new file mode 100644
index 000000000000..543f213b3826
--- /dev/null
+++ b/pkgs/by-name/au/audacious-bare/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenv,
+  audacious-plugins,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  qt6,
+  withPlugins ? false,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "audacious";
+  version = "4.4.2";
+
+  src = fetchFromGitHub {
+    owner = "audacious-media-player";
+    repo = "audacious";
+    rev = "${pname}-${version}";
+    hash = "sha256-Vh39uY15Pj2TbPk8gU55YykhFf5ytSUxN2gJ0VlC3tQ=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtsvg
+    qt6.qtwayland
+  ];
+
+  mesonFlags = [
+    "-Dgtk=false"
+    "-Dbuildstamp=NixOS"
+  ];
+
+  postInstall = lib.optionalString withPlugins ''
+    ln -s ${audacious-plugins}/lib/audacious $out/lib
+    ln -s ${audacious-plugins}/share/audacious/Skins $out/share/audacious/
+  '';
+
+  meta = {
+    description = "Lightweight and versatile audio player";
+    homepage = "https://audacious-media-player.org";
+    downloadPage = "https://github.com/audacious-media-player/audacious";
+    mainProgram = "audacious";
+    maintainers = with lib.maintainers; [
+      ramkromberg
+      ttuegel
+      thiagokokada
+    ];
+    platforms = lib.platforms.linux;
+    license = with lib.licenses; [
+      bsd2
+      bsd3 # https://github.com/audacious-media-player/audacious/blob/master/COPYING
+      gpl2
+      gpl3
+      lgpl2Plus # http://redmine.audacious-media-player.org/issues/46
+    ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b8fe79febbf7..825110881763 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13382,8 +13382,7 @@ with pkgs;
     protobuf = protobuf_21;
   };
 
-  audacious-bare = audacious.override { audacious-plugins = null; };
-  audacious = qt6Packages.callPackage ../applications/audio/audacious { };
+  audacious = audacious-bare.override { withPlugins = true; };
 
   av-98 = callPackage ../applications/networking/browsers/av-98 { };
 
