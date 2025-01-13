From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ags: rename to ags_1
Date: Mon, 13 Jan 2025 21:38:21 +0000
Message-ID: <373562.patch.f06ee37f84ab@nixpkgs.nixlore.dev>
In-Reply-To: <373562@nixpkgs.nixlore.dev>
References: <373562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373562/commits/f06ee37f84ab4967d73efdce9660c86b0224330c
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/ags/package.nix   | 80 -------------------------------
 pkgs/by-name/ag/ags_1/package.nix | 80 +++++++++++++++++++++++++++++++
 2 files changed, 80 insertions(+), 80 deletions(-)
 delete mode 100644 pkgs/by-name/ag/ags/package.nix
 create mode 100644 pkgs/by-name/ag/ags_1/package.nix

diff --git a/pkgs/by-name/ag/ags/package.nix b/pkgs/by-name/ag/ags/package.nix
deleted file mode 100644
index 09efa681b42a..000000000000
--- a/pkgs/by-name/ag/ags/package.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{
-  lib,
-  buildNpmPackage,
-  fetchFromGitHub,
-  meson,
-  ninja,
-  pkg-config,
-  gobject-introspection,
-  gjs,
-  glib-networking,
-  gnome-bluetooth,
-  gtk-layer-shell,
-  libpulseaudio,
-  libsoup_3,
-  networkmanager,
-  upower,
-  typescript,
-  wrapGAppsHook3,
-  linux-pam,
-  nix-update-script,
-}:
-
-buildNpmPackage rec {
-  pname = "ags";
-  version = "1.8.2";
-
-  src = fetchFromGitHub {
-    owner = "Aylur";
-    repo = "ags";
-    rev = "v${version}";
-    hash = "sha256-ebnkUaee/pnfmw1KmOZj+MP1g5wA+8BT/TPKmn4Dkwc=";
-    fetchSubmodules = true;
-  };
-
-  npmDepsHash = "sha256-ucWdADdMqAdLXQYKGOXHNRNM9bhjKX4vkMcQ8q/GZ20=";
-
-  mesonFlags = [ (lib.mesonBool "build_types" true) ];
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    gjs
-    gobject-introspection
-    typescript
-    wrapGAppsHook3
-  ];
-
-  # Most of the build inputs here are basically needed for their typelibs.
-  buildInputs = [
-    gjs
-    glib-networking
-    gnome-bluetooth
-    gtk-layer-shell
-    libpulseaudio
-    libsoup_3
-    linux-pam
-    networkmanager
-    upower
-  ];
-
-  postPatch = ''
-    chmod u+x ./post_install.sh && patchShebangs ./post_install.sh
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    homepage = "https://github.com/Aylur/ags";
-    description = "EWW-inspired widget system as a GJS library";
-    changelog = "https://github.com/Aylur/ags/releases/tag/v${version}";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [
-      foo-dogsquared
-      johnrtitor
-    ];
-    mainProgram = "ags";
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/ag/ags_1/package.nix b/pkgs/by-name/ag/ags_1/package.nix
new file mode 100644
index 000000000000..09efa681b42a
--- /dev/null
+++ b/pkgs/by-name/ag/ags_1/package.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  gobject-introspection,
+  gjs,
+  glib-networking,
+  gnome-bluetooth,
+  gtk-layer-shell,
+  libpulseaudio,
+  libsoup_3,
+  networkmanager,
+  upower,
+  typescript,
+  wrapGAppsHook3,
+  linux-pam,
+  nix-update-script,
+}:
+
+buildNpmPackage rec {
+  pname = "ags";
+  version = "1.8.2";
+
+  src = fetchFromGitHub {
+    owner = "Aylur";
+    repo = "ags";
+    rev = "v${version}";
+    hash = "sha256-ebnkUaee/pnfmw1KmOZj+MP1g5wA+8BT/TPKmn4Dkwc=";
+    fetchSubmodules = true;
+  };
+
+  npmDepsHash = "sha256-ucWdADdMqAdLXQYKGOXHNRNM9bhjKX4vkMcQ8q/GZ20=";
+
+  mesonFlags = [ (lib.mesonBool "build_types" true) ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    gjs
+    gobject-introspection
+    typescript
+    wrapGAppsHook3
+  ];
+
+  # Most of the build inputs here are basically needed for their typelibs.
+  buildInputs = [
+    gjs
+    glib-networking
+    gnome-bluetooth
+    gtk-layer-shell
+    libpulseaudio
+    libsoup_3
+    linux-pam
+    networkmanager
+    upower
+  ];
+
+  postPatch = ''
+    chmod u+x ./post_install.sh && patchShebangs ./post_install.sh
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/Aylur/ags";
+    description = "EWW-inspired widget system as a GJS library";
+    changelog = "https://github.com/Aylur/ags/releases/tag/v${version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      foo-dogsquared
+      johnrtitor
+    ];
+    mainProgram = "ags";
+    platforms = lib.platforms.linux;
+  };
+}
