From: "luftmensch-luftmensch" <valentinobocchetti59@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sfwbar: move to pkgs/by-name
Date: Wed, 12 Jun 2024 10:02:44 +0000
Message-ID: <319293.patch.3532ff0eaee8@nixpkgs.nixlore.dev>
In-Reply-To: <319293@nixpkgs.nixlore.dev>
References: <319293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319293/commits/3532ff0eaee85d55cf31c8b80a52c029ac618fad
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/sfwbar/default.nix | 62 ---------------------
 pkgs/by-name/sf/sfwbar/package.nix        | 65 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 -
 3 files changed, 65 insertions(+), 64 deletions(-)
 delete mode 100644 pkgs/applications/misc/sfwbar/default.nix
 create mode 100644 pkgs/by-name/sf/sfwbar/package.nix

diff --git a/pkgs/applications/misc/sfwbar/default.nix b/pkgs/applications/misc/sfwbar/default.nix
deleted file mode 100644
index d4cd21a9cb00..000000000000
--- a/pkgs/applications/misc/sfwbar/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  gtk3,
-  meson,
-  ninja,
-  json_c,
-  pkg-config,
-  gtk-layer-shell,
-  libpulseaudio,
-  libmpdclient,
-  libxkbcommon,
-  alsa-lib,
-  makeWrapper,
-}:
-stdenv.mkDerivation rec {
-  pname = "sfwbar";
-  version = "1.0_beta13";
-
-  src = fetchFromGitHub {
-    owner = "LBCrion";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-4brP1SXaWq/L0D87rvlrWhLU1oFPSwNNxBSzRr4jsTM=";
-  };
-
-  buildInputs = [
-    gtk3
-    json_c
-    gtk-layer-shell
-    libpulseaudio
-    libmpdclient
-    libxkbcommon
-    alsa-lib
-  ];
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    makeWrapper
-  ];
-
-  postFixup = ''
-    wrapProgram $out/bin/sfwbar \
-      --suffix XDG_DATA_DIRS : $out/share
-  '';
-
-  meta = {
-    homepage = "https://github.com/LBCrion/sfwbar";
-    description = "Flexible taskbar application for wayland compositors, designed with a stacking layout in mind";
-    changelog = "https://github.com/LBCrion/sfwbar/releases/tag/v${version}";
-    mainProgram = "sfwbar";
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [
-      luftmensch-luftmensch
-      NotAShelf
-    ];
-    license = lib.licenses.gpl3Only;
-  };
-}
diff --git a/pkgs/by-name/sf/sfwbar/package.nix b/pkgs/by-name/sf/sfwbar/package.nix
new file mode 100644
index 000000000000..712040333536
--- /dev/null
+++ b/pkgs/by-name/sf/sfwbar/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gtk3,
+  meson,
+  ninja,
+  json_c,
+  pkg-config,
+  gtk-layer-shell,
+  libpulseaudio,
+  libmpdclient,
+  libxkbcommon,
+  alsa-lib,
+  makeWrapper,
+}:
+let
+  version = "1.0_beta14";
+in
+stdenv.mkDerivation {
+  pname = "sfwbar";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "LBCrion";
+    repo = "sfwbar";
+    rev = "v${version}";
+    hash = "sha256-4brP1SXaWq/L0D87rvlrWhLU1oFPSwNNxBSzRr4jsTM=";
+  };
+
+  buildInputs = [
+    gtk3
+    json_c
+    gtk-layer-shell
+    libpulseaudio
+    libmpdclient
+    libxkbcommon
+    alsa-lib
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    makeWrapper
+  ];
+
+  postFixup = ''
+    wrapProgram $out/bin/sfwbar \
+      --suffix XDG_DATA_DIRS : $out/share
+  '';
+
+  meta = {
+    homepage = "https://github.com/LBCrion/sfwbar";
+    description = "Flexible taskbar application for wayland compositors, designed with a stacking layout in mind";
+    changelog = "https://github.com/LBCrion/sfwbar/releases/tag/v${version}";
+    mainProgram = "sfwbar";
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      luftmensch-luftmensch
+      NotAShelf
+    ];
+    license = lib.licenses.gpl3Only;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 169e0f6bc72c..b94a66137bf1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31647,8 +31647,6 @@ with pkgs;
     singularity-overriden-nixos
     ;
 
-  sfwbar = callPackage ../applications/misc/sfwbar { };
-
   skate = callPackage ../applications/misc/skate { };
 
   slack = callPackage ../applications/networking/instant-messengers/slack { };
