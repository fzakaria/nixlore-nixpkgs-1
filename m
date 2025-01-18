From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] warp: move to pkgs/by-name
Date: Sat, 18 Jan 2025 21:50:49 +0000
Message-ID: <374892.patch.d7bdd13dc39f@nixpkgs.nixlore.dev>
In-Reply-To: <374892@nixpkgs.nixlore.dev>
References: <374892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374892/commits/d7bdd13dc39fde857737c81c292f16c2963bcb3b
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 71527f55cd781890702b8a965f865301e671fb6b)
---
 pkgs/applications/networking/warp/default.nix | 85 -------------------
 pkgs/by-name/wa/warp/package.nix              | 85 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 85 insertions(+), 87 deletions(-)
 delete mode 100644 pkgs/applications/networking/warp/default.nix
 create mode 100644 pkgs/by-name/wa/warp/package.nix

diff --git a/pkgs/applications/networking/warp/default.nix b/pkgs/applications/networking/warp/default.nix
deleted file mode 100644
index 0f703b01f673..000000000000
--- a/pkgs/applications/networking/warp/default.nix
+++ /dev/null
@@ -1,85 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  fetchpatch2,
-  appstream-glib,
-  cargo,
-  desktop-file-utils,
-  itstool,
-  meson,
-  ninja,
-  pkg-config,
-  python3,
-  rustPlatform,
-  rustc,
-  wrapGAppsHook4,
-  glib,
-  gtk4,
-  libadwaita,
-  zbar,
-  gst_all_1,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "warp";
-  version = "0.8.0";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.gnome.org";
-    owner = "World";
-    repo = "warp";
-    rev = "v${version}";
-    hash = "sha256-BUCkENpL1soiYrM1vPNQAZGUbRj1KxWbbgXR0575zGU=";
-  };
-
-  postPatch = ''
-    patchShebangs build-aux
-  '';
-
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit src;
-    name = "${pname}-${version}";
-    hash = "sha256-afRGCd30qJMqQeEOLDBRdVNJLMfa8/F9BO4Ib/OTtvI=";
-  };
-
-  nativeBuildInputs = [
-    appstream-glib
-    desktop-file-utils
-    itstool
-    meson
-    ninja
-    pkg-config
-    python3
-    wrapGAppsHook4
-    rustPlatform.cargoSetupHook
-    cargo
-    rustc
-  ];
-
-  buildInputs =
-    [
-      glib
-      gtk4
-      libadwaita
-      zbar
-    ]
-    ++ (with gst_all_1; [
-      gstreamer
-      gst-plugins-base
-      gst-plugins-bad
-    ]);
-
-  meta = {
-    description = "Fast and secure file transfer";
-    homepage = "https://apps.gnome.org/Warp/";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [
-      dotlambda
-      foo-dogsquared
-    ];
-    platforms = lib.platforms.all;
-    mainProgram = "warp";
-    broken = stdenv.hostPlatform.isDarwin;
-  };
-}
diff --git a/pkgs/by-name/wa/warp/package.nix b/pkgs/by-name/wa/warp/package.nix
new file mode 100644
index 000000000000..0f703b01f673
--- /dev/null
+++ b/pkgs/by-name/wa/warp/package.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  fetchpatch2,
+  appstream-glib,
+  cargo,
+  desktop-file-utils,
+  itstool,
+  meson,
+  ninja,
+  pkg-config,
+  python3,
+  rustPlatform,
+  rustc,
+  wrapGAppsHook4,
+  glib,
+  gtk4,
+  libadwaita,
+  zbar,
+  gst_all_1,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "warp";
+  version = "0.8.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "World";
+    repo = "warp";
+    rev = "v${version}";
+    hash = "sha256-BUCkENpL1soiYrM1vPNQAZGUbRj1KxWbbgXR0575zGU=";
+  };
+
+  postPatch = ''
+    patchShebangs build-aux
+  '';
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit src;
+    name = "${pname}-${version}";
+    hash = "sha256-afRGCd30qJMqQeEOLDBRdVNJLMfa8/F9BO4Ib/OTtvI=";
+  };
+
+  nativeBuildInputs = [
+    appstream-glib
+    desktop-file-utils
+    itstool
+    meson
+    ninja
+    pkg-config
+    python3
+    wrapGAppsHook4
+    rustPlatform.cargoSetupHook
+    cargo
+    rustc
+  ];
+
+  buildInputs =
+    [
+      glib
+      gtk4
+      libadwaita
+      zbar
+    ]
+    ++ (with gst_all_1; [
+      gstreamer
+      gst-plugins-base
+      gst-plugins-bad
+    ]);
+
+  meta = {
+    description = "Fast and secure file transfer";
+    homepage = "https://apps.gnome.org/Warp/";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      dotlambda
+      foo-dogsquared
+    ];
+    platforms = lib.platforms.all;
+    mainProgram = "warp";
+    broken = stdenv.hostPlatform.isDarwin;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e804dc7f3994..73a397603d59 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16246,8 +16246,6 @@ with pkgs;
 
   whispers = with python3Packages; toPythonApplication whispers;
 
-  warp = callPackage ../applications/networking/warp { };
-
   warp-plus = callPackage ../by-name/wa/warp-plus/package.nix {
     buildGoModule = buildGo122Module;
   };
