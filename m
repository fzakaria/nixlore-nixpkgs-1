From: "hustlerone" <nine-ball@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_pkgs/phosh,phoc:_0.44.1_=E2=86=92_0.48.0_pkgs/phrog?= =?utf-8?q?:_init?=
Date: Sun, 18 May 2025 14:42:50 +0000
Message-ID: <408420.patch.8e85508753f7@nixpkgs.nixlore.dev>
In-Reply-To: <408420@nixpkgs.nixlore.dev>
References: <408420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408420/commits/8e85508753f71e24ae3758bf74405fa2e0283c67
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...TA_DIRS-instead-of-hardcoded-paths-t.patch | 108 +++++++++++++++
 ...-phrog-contain-schema-dir-within-drv.patch |  25 ++++
 .../display-managers/greetd/phrog/package.nix | 129 ++++++++++++++++++
 ...quick-setting-specify-missing-depend.patch |  24 ++++
 .../window-managers/phosh/default.nix         |  23 +++-
 pkgs/by-name/ph/phoc/package.nix              |  40 +++++-
 pkgs/top-level/all-packages.nix               |   1 +
 7 files changed, 338 insertions(+), 12 deletions(-)
 create mode 100644 pkgs/applications/display-managers/greetd/phrog/0001-nixos-Use-XDG_DATA_DIRS-instead-of-hardcoded-paths-t.patch
 create mode 100644 pkgs/applications/display-managers/greetd/phrog/0001-nixos-phrog-contain-schema-dir-within-drv.patch
 create mode 100644 pkgs/applications/display-managers/greetd/phrog/package.nix
 create mode 100644 pkgs/applications/window-managers/phosh/0001-plugins-scaling-quick-setting-specify-missing-depend.patch

diff --git a/pkgs/applications/display-managers/greetd/phrog/0001-nixos-Use-XDG_DATA_DIRS-instead-of-hardcoded-paths-t.patch b/pkgs/applications/display-managers/greetd/phrog/0001-nixos-Use-XDG_DATA_DIRS-instead-of-hardcoded-paths-t.patch
new file mode 100644
index 000000000000..372801397bd6
--- /dev/null
+++ b/pkgs/applications/display-managers/greetd/phrog/0001-nixos-Use-XDG_DATA_DIRS-instead-of-hardcoded-paths-t.patch
@@ -0,0 +1,108 @@
+From 649ea7ca0359f6b25d3bfa6e6b790c3287413e87 Mon Sep 17 00:00:00 2001
+From: hustlerone <nine-ball@tutanota.com>
+Date: Mon, 19 May 2025 16:48:24 +0200
+Subject: [PATCH] nixos: Use XDG_DATA_DIRS instead of hardcoded paths to
+ sessions
+
+---
+ Cargo.lock      |  7 +++++++
+ Cargo.toml      |  1 +
+ src/sessions.rs | 40 +++++++++++++++++++++++++++++++++-------
+ 3 files changed, 41 insertions(+), 7 deletions(-)
+
+diff --git a/Cargo.lock b/Cargo.lock
+index bd9ee40..9afa306 100644
+--- a/Cargo.lock
++++ b/Cargo.lock
+@@ -940,6 +940,12 @@ version = "1.0.11"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "49f1f14873335454500d59611f1cf4a4b0f786f9ac11f4312a78e4cf2566695b"
+ 
++[[package]]
++name = "lazy_static"
++version = "1.5.0"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "bbd2bcb4c963f2ddae06a2efc7e9f3591312473c50c6685e1f298068316e66fe"
++
+ [[package]]
+ name = "libc"
+ version = "0.2.158"
+@@ -1124,6 +1130,7 @@ dependencies = [
+  "greetd_ipc",
+  "gtk",
+  "input-event-codes",
++ "lazy_static",
+  "libhandy",
+  "libphosh",
+  "log",
+diff --git a/Cargo.toml b/Cargo.toml
+index d963e09..a25f513 100644
+--- a/Cargo.toml
++++ b/Cargo.toml
+@@ -16,6 +16,7 @@ nix = { version = "0.29", features = ["signal"] }
+ async-global-executor = "2.4.1"
+ futures-util = "0.3.30"
+ log = "0.4.22"
++lazy_static = "^1.4"
+ 
+ [dependencies.glib]
+ version = "0.18"
+diff --git a/src/sessions.rs b/src/sessions.rs
+index d12198c..79a2b3c 100644
+--- a/src/sessions.rs
++++ b/src/sessions.rs
+@@ -3,18 +3,44 @@ use glib::warn;
+ use glob::glob;
+ use gtk::gio::DesktopAppInfo;
+ use gtk::prelude::*;
+-use std::collections::HashMap;
++use lazy_static::lazy_static;
++use std::{
++  collections::HashMap,
++  path::{Path, PathBuf},
++  env,
++};
+ 
+ static G_LOG_DOMAIN: &str = "phrog-sessions";
+ 
++lazy_static! {
++    // Snippet copied from https://github.com/apognu/tuigreet
++
++    static ref XDG_DATA_DIRS: Vec<PathBuf> = {
++        let value = env::var("XDG_DATA_DIRS").unwrap_or("/usr/local/share:/usr/share".to_string());
++        env::split_paths(&value).filter(|p| p.is_absolute()).collect()
++    };
++}
++
+ pub fn sessions() -> Vec<SessionObject> {
+     let mut sessions = HashMap::new();
+-    session_list(
+-        "/usr/share/wayland-sessions/*.desktop",
+-        "wayland",
+-        &mut sessions,
+-    );
+-    session_list("/usr/share/xsessions/*.desktop", "x11", &mut sessions);
++
++    for DIR in XDG_DATA_DIRS.iter() {
++        let wl_dir = DIR.join("wayland-sessions/*.desktop");
++        let x11_dir = DIR.join("wayland-sessions/*.desktop");
++
++        session_list(
++            &wl_dir.into_os_string().into_string().unwrap(),
++            "wayland",
++            &mut sessions,
++        );
++
++        session_list(
++            &x11_dir.into_os_string().into_string().unwrap(),
++            "wayland",
++            &mut sessions,
++        );        
++    };
++
+     sessions.values().cloned().collect()
+ }
+ 
+-- 
+2.49.0
+
diff --git a/pkgs/applications/display-managers/greetd/phrog/0001-nixos-phrog-contain-schema-dir-within-drv.patch b/pkgs/applications/display-managers/greetd/phrog/0001-nixos-phrog-contain-schema-dir-within-drv.patch
new file mode 100644
index 000000000000..b085d7c6781a
--- /dev/null
+++ b/pkgs/applications/display-managers/greetd/phrog/0001-nixos-phrog-contain-schema-dir-within-drv.patch
@@ -0,0 +1,25 @@
+From 6e8d04051ef4e40e64b3daba998a57f66a224cf7 Mon Sep 17 00:00:00 2001
+From: hustlerone <nine-ball@tutanota.com>
+Date: Mon, 19 May 2025 12:02:37 +0200
+Subject: [PATCH] nixos/phrog: contain schema dir within drv
+
+---
+ build.rs | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/build.rs b/build.rs
+index 4cecdb0..0f8d8ea 100644
+--- a/build.rs
++++ b/build.rs
+@@ -9,7 +9,7 @@ fn main() {
+     );
+ 
+     let schema_path =
+-        PathBuf::from(std::env::var("HOME").unwrap()).join(".local/share/glib-2.0/schemas");
++        PathBuf::from("{interp}");
+     std::fs::create_dir_all(&schema_path).expect("failed to create schema dir");
+ 
+     let phrog_gschema = PathBuf::from("data/mobi.phosh.phrog.gschema.xml");
+-- 
+2.49.0
+
diff --git a/pkgs/applications/display-managers/greetd/phrog/package.nix b/pkgs/applications/display-managers/greetd/phrog/package.nix
new file mode 100644
index 000000000000..9cfd0be060a0
--- /dev/null
+++ b/pkgs/applications/display-managers/greetd/phrog/package.nix
@@ -0,0 +1,129 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  stdenv,
+  nixosTests,
+  makeDesktopItem,
+  installShellFiles,
+
+  dbus,
+  polkit,
+
+  phosh,
+  pkg-config,
+  gobject-introspection,
+  gdk-pixbuf,
+  atkmm,
+  gtk3,
+  gtk4,
+  libhandy,
+  glib,
+  wrapGAppsHook4,
+  gsettings-desktop-schemas,
+  gnome-settings-daemon,
+  gnome-session,
+  accountsservice,
+  squeekboard,
+  calls,
+}:
+let
+  oskItem = makeDesktopItem {
+    name = "sm.puri.OSK0";
+    desktopName = "On-screen keyboard";
+    exec = "${squeekboard}/bin/squeekboard";
+    categories = [
+      "GNOME"
+      "Core"
+    ];
+    onlyShowIn = [ "GNOME" ];
+    noDisplay = true;
+    extraConfig = {
+      X-GNOME-Autostart-Phase = "Panel";
+      X-GNOME-Provides = "inputmethod";
+      X-GNOME-Autostart-Notify = "true";
+      X-GNOME-AutoRestart = "true";
+    };
+  };
+in
+rustPlatform.buildRustPackage rec {
+  pname = "phrog";
+  version = "0.46.0";
+
+  src = fetchFromGitHub {
+    owner = "samcday";
+    repo = "phrog";
+    rev = version;
+    hash = "sha256-dhoBGlg/UyvO60Kd8BMnVWxDXVSiM+fUnA9ef/oOcMA=";
+  };
+
+  cargoHash = "sha256-Obz/pnNmMbZjkwerNxqu3/O9pYfaCjYJHOvSF72VEwM=";
+
+  doCheck = false; # There's no access to dbus daemon anyway, so we can't run `test_accent_colours`. The unit tests also require GNOME and a Wayland session.
+
+  nativeBuildInputs = [
+    pkg-config
+    gobject-introspection
+    wrapGAppsHook4
+    installShellFiles
+  ];
+
+  buildInputs = [
+    phosh
+    gdk-pixbuf
+    atkmm
+    gtk4
+    gtk3
+    libhandy
+    gsettings-desktop-schemas
+    gnome-settings-daemon
+    gnome-session
+    glib
+    accountsservice
+    squeekboard
+    oskItem
+    calls
+    polkit
+  ];
+
+  # Phrog wants to access $XDG_HOME. This is not allowed.
+  # It also has hardcoded paths for sessions. This is also not allowed.
+
+  patches = [
+    ./0001-nixos-phrog-contain-schema-dir-within-drv.patch
+  ];
+
+  cargoPatches = [
+    ./0001-nixos-Use-XDG_DATA_DIRS-instead-of-hardcoded-paths-t.patch
+  ];
+
+  preConfigure = ''
+    mkdir $out/share/glib-2.0/schemas/ -p
+
+    substituteInPlace build.rs \
+    --replace-fail "{interp}" "$out/share/glib-2.0/schemas" \
+  '';
+
+  postFixup = ''
+    mkdir $out/share/gnome-session/sessions -p
+    mkdir $out/share/wayland-sessions -p
+
+    cp data/phrog.session $out/share/gnome-session/sessions/phrog.session
+    cp data/mobi.phosh.Phrog.desktop $out/share/wayland-sessions
+  '';
+
+  passthru = {
+    providedSessions = [ "mobi.phosh.Phrog" ];
+    tests.phosh = nixosTests.phosh;
+  };
+
+  meta = {
+    description = "A greeter that works on mobile devices and also other kinds of computers";
+    homepage = "https://github.com/samcday/phrog";
+    changelog = "https://github.com/samcday/phrog/releases/tag/${version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ hustlerone ];
+    platforms = lib.platforms.linux;
+    mainProgram = "phrog";
+  };
+}
diff --git a/pkgs/applications/window-managers/phosh/0001-plugins-scaling-quick-setting-specify-missing-depend.patch b/pkgs/applications/window-managers/phosh/0001-plugins-scaling-quick-setting-specify-missing-depend.patch
new file mode 100644
index 000000000000..868ca9269d21
--- /dev/null
+++ b/pkgs/applications/window-managers/phosh/0001-plugins-scaling-quick-setting-specify-missing-depend.patch
@@ -0,0 +1,24 @@
+From d54a6ffc50354a975491f1aa672f44a17babe6e0 Mon Sep 17 00:00:00 2001
+From: hustlerone <nine-ball@tutanota.com>
+Date: Sun, 18 May 2025 15:20:31 +0200
+Subject: [PATCH] plugins/scaling-quick-setting: specify missing dependency
+
+---
+ plugins/meson.build | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/plugins/meson.build b/plugins/meson.build
+index e9fffe64..1937e7c0 100644
+--- a/plugins/meson.build
++++ b/plugins/meson.build
+@@ -87,6 +87,7 @@ if get_option('lockscreen-plugins') or get_option('quick-setting-plugins')
+       libhandy_dep,
+       libnm_dep,
+       phosh_plugins_dep,
++      gio_unix_dep
+     ],
+   )
+ 
+-- 
+2.49.0
+
diff --git a/pkgs/applications/window-managers/phosh/default.nix b/pkgs/applications/window-managers/phosh/default.nix
index 825b34dd58b2..25ea7d058eba 100644
--- a/pkgs/applications/window-managers/phosh/default.nix
+++ b/pkgs/applications/window-managers/phosh/default.nix
@@ -19,6 +19,7 @@
   glib,
   modemmanager,
   gtk4,
+  gtk3,
   gnome-bluetooth,
   gnome-control-center,
   gnome-desktop,
@@ -39,26 +40,29 @@
   evolution-data-server,
   nixosTests,
   gmobile,
+  gobject-introspection,
+  appstream,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "phosh";
-  version = "0.44.1";
+  version = "0.48.0";
 
   src = fetchurl {
     # Release tarball which includes subprojects gvc and libcall-ui
     url = with finalAttrs; "https://sources.phosh.mobi/releases/${pname}/${pname}-${version}.tar.xz";
-    hash = "sha256-rczGr7YSmVFu13oa3iSTmSQ4jsjl7lv38zQtD7WmDis=";
+    hash = "sha256-GZKxIQgEudCabSC40UqbXgrwjPjdz8X+aoyXNdFzL20=";
   };
 
   nativeBuildInputs = [
-    libadwaita
+    libadwaita.dev
     meson
     ninja
     pkg-config
     python3
     wayland-scanner
     wrapGAppsHook4
+    gobject-introspection
   ];
 
   buildInputs = [
@@ -71,7 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
     callaudiod
     evolution-data-server
     pulseaudio
-    glib
+    glib.dev
     modemmanager
     gcr
     networkmanager
@@ -81,12 +85,19 @@ stdenv.mkDerivation (finalAttrs: {
     gnome-control-center
     gnome-desktop
     gnome-session
-    gtk4
+    gtk4.dev
+    gtk3.dev
     pam
     systemd
     upower
     wayland
     feedbackd
+    appstream
+  ];
+
+  patches = [
+    # https://gitlab.gnome.org/World/Phosh/phosh/-/merge_requests/1742
+    ./0001-plugins-scaling-quick-setting-specify-missing-depend.patch
   ];
 
   nativeCheckInputs = [
@@ -101,6 +112,8 @@ stdenv.mkDerivation (finalAttrs: {
     "-Dcompositor=${phoc}/bin/phoc"
     # Save some time building if tests are disabled
     "-Dtests=${lib.boolToString finalAttrs.finalPackage.doCheck}"
+    # We need this for phrog
+    "-Dbindings-lib=true"
   ];
 
   checkPhase = ''
diff --git a/pkgs/by-name/ph/phoc/package.nix b/pkgs/by-name/ph/phoc/package.nix
index 084542190c57..171fe5e0e86b 100644
--- a/pkgs/by-name/ph/phoc/package.nix
+++ b/pkgs/by-name/ph/phoc/package.nix
@@ -4,6 +4,7 @@
   stdenvNoCC,
   fetchFromGitLab,
   meson,
+  cacert,
   ninja,
   pkg-config,
   python3,
@@ -19,17 +20,18 @@
   wayland,
   libdrm,
   libxkbcommon,
-  wlroots_0_17,
+  wlroots_0_19,
   xorg,
   directoryListingUpdater,
   nixosTests,
   testers,
   gmobile,
+  git,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "phoc";
-  version = "0.44.1";
+  version = "0.48.0";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
@@ -37,7 +39,25 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "Phosh";
     repo = "phoc";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Whke7wTRp5NaRauiiQZLjs0pSD1uAyr0aAhlK5e1+Hw=";
+    hash = "sha256-hyepFyXlZd9Qs8PRNpesiANj81Ea2PjoGMUvCiBlM+k=";
+
+    # https://discourse.nixos.org/t/best-practices-for-meson-wrapped-subprojects-with-patches/26845/4
+
+    nativeBuildInputs = [
+      meson
+      ninja
+      git
+      cacert
+      pkg-config
+    ];
+
+    postFetch = ''
+      (
+        cd "$out"
+        meson subprojects download "$(basename "gvdb" .wrap)"
+        rm -rf subprojects/$(basename "gvdb" .wrap)/.git
+      )
+    '';
   };
 
   nativeBuildInputs = [
@@ -66,11 +86,17 @@ stdenv.mkDerivation (finalAttrs: {
     gmobile
   ];
 
-  mesonFlags = [ "-Dembed-wlroots=disabled" ];
+  mesonFlags = [
+    "-Dembed-wlroots=disabled"
+  ];
+
+  mesonInstallFlags = [
+    "--skip-subprojects"
+  ];
+
+  # Apply vendored patches for wlroots
 
-  # Patch wlroots to remove a check which crashes Phosh.
-  # This patch can be found within the phoc source tree.
-  wlroots = wlroots_0_17.overrideAttrs (old: {
+  wlroots = wlroots_0_19.overrideAttrs (old: {
     patches = (old.patches or [ ]) ++ [
       (stdenvNoCC.mkDerivation {
         name = "0001-Revert-layer-shell-error-on-0-dimension-without-anch.patch";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 24c056e43231..dad3ebd39d64 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12342,6 +12342,7 @@ with pkgs;
       regreet = callPackage ../applications/display-managers/greetd/regreet.nix { };
       tuigreet = callPackage ../applications/display-managers/greetd/tuigreet.nix { };
       wlgreet = callPackage ../applications/display-managers/greetd/wlgreet.nix { };
+      phrog = callPackage ../applications/display-managers/greetd/phrog/package.nix { };
     }
     // lib.optionalAttrs config.allowAliases {
       dlm = throw "greetd.dlm has been removed as it is broken and abandoned upstream"; # Added 2024-07-15
