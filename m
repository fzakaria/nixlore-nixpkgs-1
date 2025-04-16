From: "Emery Hemingway" <emery@slow.janky.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] greetd.*: move to top-level
Date: Wed, 16 Apr 2025 13:38:54 +0000
Message-ID: <399215.patch.af041130688c@nixpkgs.nixlore.dev>
In-Reply-To: <399215@nixpkgs.nixlore.dev>
References: <399215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399215/commits/af041130688c54b5ec2cb2affe3eda8cf6eda7a8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add myself to unmaintained greeters.
- Add meta.mainProgram where missing
---
 nixos/modules/programs/regreet.nix            |  2 +-
 .../services/display-managers/greetd.nix      |  6 +-
 nixos/tests/greetd-no-shadow.nix              |  2 +-
 .../display-managers/greetd/default.nix       | 53 -------------
 .../display-managers/greetd/gtkgreet.nix      | 65 ----------------
 .../display-managers/greetd/regreet.nix       | 48 ------------
 .../display-managers/greetd/tuigreet.nix      | 42 ----------
 .../display-managers/greetd/wlgreet.nix       | 42 ----------
 pkgs/by-name/gr/greetd/package.nix            | 78 +++++++++++++++++++
 pkgs/by-name/gt/gtkgreet/package.nix          | 65 ++++++++++++++++
 pkgs/by-name/re/regreet/package.nix           | 48 ++++++++++++
 pkgs/by-name/tu/tuigreet/package.nix          | 42 ++++++++++
 pkgs/by-name/wl/wlgreet/package.nix           | 42 ++++++++++
 pkgs/top-level/all-packages.nix               | 13 ----
 14 files changed, 280 insertions(+), 268 deletions(-)
 delete mode 100644 pkgs/applications/display-managers/greetd/default.nix
 delete mode 100644 pkgs/applications/display-managers/greetd/gtkgreet.nix
 delete mode 100644 pkgs/applications/display-managers/greetd/regreet.nix
 delete mode 100644 pkgs/applications/display-managers/greetd/tuigreet.nix
 delete mode 100644 pkgs/applications/display-managers/greetd/wlgreet.nix
 create mode 100644 pkgs/by-name/gr/greetd/package.nix
 create mode 100644 pkgs/by-name/gt/gtkgreet/package.nix
 create mode 100644 pkgs/by-name/re/regreet/package.nix
 create mode 100644 pkgs/by-name/tu/tuigreet/package.nix
 create mode 100644 pkgs/by-name/wl/wlgreet/package.nix

diff --git a/nixos/modules/programs/regreet.nix b/nixos/modules/programs/regreet.nix
index d865b1008b45..003b19629e6b 100644
--- a/nixos/modules/programs/regreet.nix
+++ b/nixos/modules/programs/regreet.nix
@@ -25,7 +25,7 @@ in
       '';
     };
 
-    package = lib.mkPackageOption pkgs [ "greetd" "regreet" ] { };
+    package = lib.mkPackageOption pkgs [ "regreet" ] { };
 
     settings = lib.mkOption {
       type = settingsFormat.type;
diff --git a/nixos/modules/services/display-managers/greetd.nix b/nixos/modules/services/display-managers/greetd.nix
index ece50eda7927..9b34545cf0b7 100644
--- a/nixos/modules/services/display-managers/greetd.nix
+++ b/nixos/modules/services/display-managers/greetd.nix
@@ -13,14 +13,14 @@ in
   options.services.greetd = {
     enable = lib.mkEnableOption "greetd, a minimal and flexible login manager daemon";
 
-    package = lib.mkPackageOption pkgs [ "greetd" "greetd" ] { };
+    package = lib.mkPackageOption pkgs [ "greetd" ] { };
 
     settings = lib.mkOption {
       type = settingsFormat.type;
       example = lib.literalExpression ''
         {
           default_session = {
-            command = "''${pkgs.greetd.greetd}/bin/agreety --cmd sway";
+            command = "''${lib.getExe' pkgs.greetd "agreety"} --cmd sway";
           };
         }
       '';
@@ -98,7 +98,7 @@ in
       };
 
       serviceConfig = {
-        ExecStart = "${pkgs.greetd.greetd}/bin/greetd --config ${settingsFormat.generate "greetd.toml" cfg.settings}";
+        ExecStart = "${lib.getExe cfg.package} --config ${settingsFormat.generate "greetd.toml" cfg.settings}";
 
         Restart = lib.mkIf cfg.restart "on-success";
 
diff --git a/nixos/tests/greetd-no-shadow.nix b/nixos/tests/greetd-no-shadow.nix
index 0bbf4faa3d9c..a5401102c799 100644
--- a/nixos/tests/greetd-no-shadow.nix
+++ b/nixos/tests/greetd-no-shadow.nix
@@ -28,7 +28,7 @@ import ./make-test-python.nix (
           enable = true;
           settings = {
             default_session = {
-              command = "${pkgs.greetd.greetd}/bin/agreety --cmd bash";
+              command = "${pkgs.greetd}/bin/agreety --cmd bash";
             };
           };
         };
diff --git a/pkgs/applications/display-managers/greetd/default.nix b/pkgs/applications/display-managers/greetd/default.nix
deleted file mode 100644
index 8ef7bd41bbbf..000000000000
--- a/pkgs/applications/display-managers/greetd/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  rustPlatform,
-  lib,
-  fetchFromSourcehut,
-  pam,
-  scdoc,
-  installShellFiles,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "greetd";
-  version = "0.10.3";
-
-  src = fetchFromSourcehut {
-    owner = "~kennylevinsen";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-jgvYnjt7j4uubpBxrYM3YiUfF1PWuHAN1kwnv6Y+bMg=";
-  };
-
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-JwTLZawY9+M09IDbMPoNUcNrnW1C2OVlEVn1n7ol6dY=";
-
-  nativeBuildInputs = [
-    scdoc
-    installShellFiles
-  ];
-
-  buildInputs = [
-    pam
-  ];
-
-  postInstall = ''
-    for f in man/*; do
-      scdoc < "$f" > "$(sed 's/-\([0-9]\)\.scd$/.\1/' <<< "$f")"
-      rm "$f"
-    done
-    installManPage man/*
-  '';
-
-  meta = with lib; {
-    description = "Minimal and flexible login manager daemon";
-    longDescription = ''
-      greetd is a minimal and flexible login manager daemon
-      that makes no assumptions about what you want to launch.
-      Comes with agreety, a simple, text-based greeter.
-    '';
-    homepage = "https://sr.ht/~kennylevinsen/greetd/";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/applications/display-managers/greetd/gtkgreet.nix b/pkgs/applications/display-managers/greetd/gtkgreet.nix
deleted file mode 100644
index 425e4c1790b3..000000000000
--- a/pkgs/applications/display-managers/greetd/gtkgreet.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromSourcehut,
-  wrapGAppsHook3,
-  pkg-config,
-  cmake,
-  meson,
-  ninja,
-  gtk3,
-  gtk-layer-shell,
-  json_c,
-  librsvg,
-  scdoc,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gtkgreet";
-  version = "0.8";
-
-  src = fetchFromSourcehut {
-    owner = "~kennylevinsen";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-GKBYql0hzqB6uY87SsAqHwf3qLAr7xznMnAjRtP4HS8=";
-  };
-
-  depsBuildBuild = [ pkg-config ];
-  nativeBuildInputs = [
-    pkg-config
-    meson
-    ninja
-    cmake
-    scdoc
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    gtk3
-    gtk-layer-shell
-    json_c
-    librsvg
-  ];
-
-  mesonFlags = [
-    "-Dlayershell=enabled"
-  ];
-
-  postPatch = ''
-    substituteInPlace meson.build \
-      --replace "dependency('scdoc'," "dependency('scdoc', native:true,"
-  '';
-
-  # G_APPLICATION_FLAGS_NONE is deprecated in GLib 2.73.3+.
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-declarations";
-
-  meta = with lib; {
-    description = "GTK based greeter for greetd, to be run under cage or similar";
-    homepage = "https://git.sr.ht/~kennylevinsen/gtkgreet";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ ];
-    platforms = platforms.linux;
-    mainProgram = "gtkgreet";
-  };
-}
diff --git a/pkgs/applications/display-managers/greetd/regreet.nix b/pkgs/applications/display-managers/greetd/regreet.nix
deleted file mode 100644
index ec537e7b0d85..000000000000
--- a/pkgs/applications/display-managers/greetd/regreet.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  pkg-config,
-  wrapGAppsHook4,
-  glib,
-  gtk4,
-  pango,
-  librsvg,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "regreet";
-  version = "0.2.0";
-
-  src = fetchFromGitHub {
-    owner = "rharish101";
-    repo = "ReGreet";
-    rev = version;
-    hash = "sha256-f8Xvno5QqmWz4SUiFYDvs8lFU1ZaqQ8gpTaVzWxW4T8=";
-  };
-
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-abCQ3RsnZ/a1DbjQFOiA7Xs7bbqSJxwNps8yV6Q4FIw=";
-
-  buildFeatures = [ "gtk4_8" ];
-
-  nativeBuildInputs = [
-    pkg-config
-    wrapGAppsHook4
-  ];
-  buildInputs = [
-    glib
-    gtk4
-    pango
-    librsvg
-  ];
-
-  meta = with lib; {
-    description = "Clean and customizable greeter for greetd";
-    homepage = "https://github.com/rharish101/ReGreet";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ fufexan ];
-    platforms = platforms.linux;
-    mainProgram = "regreet";
-  };
-}
diff --git a/pkgs/applications/display-managers/greetd/tuigreet.nix b/pkgs/applications/display-managers/greetd/tuigreet.nix
deleted file mode 100644
index dda898b9dd50..000000000000
--- a/pkgs/applications/display-managers/greetd/tuigreet.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-
-  installShellFiles,
-  scdoc,
-}:
-rustPlatform.buildRustPackage rec {
-  pname = "tuigreet";
-  version = "0.9.1";
-
-  src = fetchFromGitHub {
-    owner = "apognu";
-    repo = "tuigreet";
-    rev = "refs/tags/${version}";
-    sha256 = "sha256-e0YtpakEaaWdgu+bMr2VFoUc6+SUMFk4hYtSyk5aApY=";
-  };
-
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-w6ZOqpwogKoN4oqqI1gFqY8xAnfvhEBVaL8/6JXpKXs=";
-
-  nativeBuildInputs = [
-    installShellFiles
-    scdoc
-  ];
-
-  postInstall = ''
-    scdoc < contrib/man/tuigreet-1.scd > tuigreet.1
-    installManPage tuigreet.1
-  '';
-
-  meta = {
-    description = "Graphical console greeter for greetd";
-    homepage = "https://github.com/apognu/tuigreet";
-    changelog = "https://github.com/apognu/tuigreet/releases/tag/${version}";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ ];
-    platforms = lib.platforms.linux;
-    mainProgram = "tuigreet";
-  };
-}
diff --git a/pkgs/applications/display-managers/greetd/wlgreet.nix b/pkgs/applications/display-managers/greetd/wlgreet.nix
deleted file mode 100644
index 793f14f02907..000000000000
--- a/pkgs/applications/display-managers/greetd/wlgreet.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromSourcehut,
-  autoPatchelfHook,
-  gcc-unwrapped,
-  wayland,
-  libxkbcommon,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "wlgreet";
-  version = "0.5.0";
-
-  src = fetchFromSourcehut {
-    owner = "~kennylevinsen";
-    repo = pname;
-    rev = version;
-    hash = "sha256-TQTHFBOTxtSuzrAG4cjZ9oirl80xc0rPdYeLJ0t39DQ=";
-  };
-
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-ITo9qvcT5aOybWLV7kn9BZbux6uxx1RwRGWCGQYdZ2I=";
-
-  nativeBuildInputs = [ autoPatchelfHook ];
-  buildInputs = [ gcc-unwrapped ];
-
-  runtimeDependencies = map lib.getLib [
-    gcc-unwrapped
-    wayland
-    libxkbcommon
-  ];
-
-  meta = with lib; {
-    description = "Raw wayland greeter for greetd, to be run under sway or similar";
-    mainProgram = "wlgreet";
-    homepage = "https://git.sr.ht/~kennylevinsen/wlgreet";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/gr/greetd/package.nix b/pkgs/by-name/gr/greetd/package.nix
new file mode 100644
index 000000000000..a5a4db5b9862
--- /dev/null
+++ b/pkgs/by-name/gr/greetd/package.nix
@@ -0,0 +1,78 @@
+{
+  rustPlatform,
+  lib,
+  fetchFromSourcehut,
+  pam,
+  scdoc,
+  installShellFiles,
+  nixosTests,
+
+  config,
+  greetd,
+  gtkgreet,
+  regreet,
+  tuigreet,
+  wlgreet,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "greetd";
+  version = "0.10.3";
+
+  src = fetchFromSourcehut {
+    owner = "~kennylevinsen";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-jgvYnjt7j4uubpBxrYM3YiUfF1PWuHAN1kwnv6Y+bMg=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-JwTLZawY9+M09IDbMPoNUcNrnW1C2OVlEVn1n7ol6dY=";
+
+  nativeBuildInputs = [
+    scdoc
+    installShellFiles
+  ];
+
+  buildInputs = [
+    pam
+  ];
+
+  postInstall = ''
+    for f in man/*; do
+      scdoc < "$f" > "$(sed 's/-\([0-9]\)\.scd$/.\1/' <<< "$f")"
+      rm "$f"
+    done
+    installManPage man/*
+  '';
+
+  passthru = {
+    tests.no-shadow = nixosTests.greetd-no-shadow;
+  };
+
+  meta = {
+    description = "Minimal and flexible login manager daemon";
+    longDescription = ''
+      greetd is a minimal and flexible login manager daemon
+      that makes no assumptions about what you want to launch.
+      Comes with agreety, a simple, text-based greeter.
+    '';
+    homepage = "https://sr.ht/~kennylevinsen/greetd/";
+    mainProgram = "greetd";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ehmry ];
+    platforms = lib.platforms.linux;
+  };
+}
+// lib.optionalAttrs config.allowAliases (
+  lib.mapAttrs (name: pkg: lib.warn "pkgs.greetd.${name} moved to pkgs.${name}" pkg) {
+    inherit
+      greetd
+      gtkgreet
+      regreet
+      tuigreet
+      wlgreet
+      ;
+    dlm = throw "greetd.dlm has been removed as it is broken and abandoned upstream"; # Added 2024-07-15
+  }
+)
diff --git a/pkgs/by-name/gt/gtkgreet/package.nix b/pkgs/by-name/gt/gtkgreet/package.nix
new file mode 100644
index 000000000000..461ecdc9335a
--- /dev/null
+++ b/pkgs/by-name/gt/gtkgreet/package.nix
@@ -0,0 +1,65 @@
+{
+  stdenv,
+  lib,
+  fetchFromSourcehut,
+  wrapGAppsHook3,
+  pkg-config,
+  cmake,
+  meson,
+  ninja,
+  gtk3,
+  gtk-layer-shell,
+  json_c,
+  librsvg,
+  scdoc,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gtkgreet";
+  version = "0.8";
+
+  src = fetchFromSourcehut {
+    owner = "~kennylevinsen";
+    repo = "gtkgreet";
+    rev = finalAttrs.version;
+    sha256 = "sha256-GKBYql0hzqB6uY87SsAqHwf3qLAr7xznMnAjRtP4HS8=";
+  };
+
+  depsBuildBuild = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    meson
+    ninja
+    cmake
+    scdoc
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    gtk3
+    gtk-layer-shell
+    json_c
+    librsvg
+  ];
+
+  mesonFlags = [
+    "-Dlayershell=enabled"
+  ];
+
+  postPatch = ''
+    substituteInPlace meson.build \
+      --replace "dependency('scdoc'," "dependency('scdoc', native:true,"
+  '';
+
+  # G_APPLICATION_FLAGS_NONE is deprecated in GLib 2.73.3+.
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-declarations";
+
+  meta = {
+    description = "GTK based greeter for greetd, to be run under cage or similar";
+    homepage = "https://git.sr.ht/~kennylevinsen/gtkgreet";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ehmry ];
+    platforms = lib.platforms.linux;
+    mainProgram = "gtkgreet";
+  };
+})
diff --git a/pkgs/by-name/re/regreet/package.nix b/pkgs/by-name/re/regreet/package.nix
new file mode 100644
index 000000000000..ec537e7b0d85
--- /dev/null
+++ b/pkgs/by-name/re/regreet/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  wrapGAppsHook4,
+  glib,
+  gtk4,
+  pango,
+  librsvg,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "regreet";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "rharish101";
+    repo = "ReGreet";
+    rev = version;
+    hash = "sha256-f8Xvno5QqmWz4SUiFYDvs8lFU1ZaqQ8gpTaVzWxW4T8=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-abCQ3RsnZ/a1DbjQFOiA7Xs7bbqSJxwNps8yV6Q4FIw=";
+
+  buildFeatures = [ "gtk4_8" ];
+
+  nativeBuildInputs = [
+    pkg-config
+    wrapGAppsHook4
+  ];
+  buildInputs = [
+    glib
+    gtk4
+    pango
+    librsvg
+  ];
+
+  meta = with lib; {
+    description = "Clean and customizable greeter for greetd";
+    homepage = "https://github.com/rharish101/ReGreet";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ fufexan ];
+    platforms = platforms.linux;
+    mainProgram = "regreet";
+  };
+}
diff --git a/pkgs/by-name/tu/tuigreet/package.nix b/pkgs/by-name/tu/tuigreet/package.nix
new file mode 100644
index 000000000000..7226d47c3d8c
--- /dev/null
+++ b/pkgs/by-name/tu/tuigreet/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+
+  installShellFiles,
+  scdoc,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "tuigreet";
+  version = "0.9.1";
+
+  src = fetchFromGitHub {
+    owner = "apognu";
+    repo = "tuigreet";
+    rev = "refs/tags/${version}";
+    sha256 = "sha256-e0YtpakEaaWdgu+bMr2VFoUc6+SUMFk4hYtSyk5aApY=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-w6ZOqpwogKoN4oqqI1gFqY8xAnfvhEBVaL8/6JXpKXs=";
+
+  nativeBuildInputs = [
+    installShellFiles
+    scdoc
+  ];
+
+  postInstall = ''
+    scdoc < contrib/man/tuigreet-1.scd > tuigreet.1
+    installManPage tuigreet.1
+  '';
+
+  meta = {
+    description = "Graphical console greeter for greetd";
+    homepage = "https://github.com/apognu/tuigreet";
+    changelog = "https://github.com/apognu/tuigreet/releases/tag/${version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ehmry ];
+    platforms = lib.platforms.linux;
+    mainProgram = "tuigreet";
+  };
+}
diff --git a/pkgs/by-name/wl/wlgreet/package.nix b/pkgs/by-name/wl/wlgreet/package.nix
new file mode 100644
index 000000000000..04bd7e458dfc
--- /dev/null
+++ b/pkgs/by-name/wl/wlgreet/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromSourcehut,
+  autoPatchelfHook,
+  gcc-unwrapped,
+  wayland,
+  libxkbcommon,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "wlgreet";
+  version = "0.5.0";
+
+  src = fetchFromSourcehut {
+    owner = "~kennylevinsen";
+    repo = pname;
+    rev = version;
+    hash = "sha256-TQTHFBOTxtSuzrAG4cjZ9oirl80xc0rPdYeLJ0t39DQ=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-ITo9qvcT5aOybWLV7kn9BZbux6uxx1RwRGWCGQYdZ2I=";
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+  buildInputs = [ gcc-unwrapped ];
+
+  runtimeDependencies = map lib.getLib [
+    gcc-unwrapped
+    wayland
+    libxkbcommon
+  ];
+
+  meta = {
+    description = "Raw wayland greeter for greetd, to be run under sway or similar";
+    mainProgram = "wlgreet";
+    homepage = "https://git.sr.ht/~kennylevinsen/wlgreet";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ehmry ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 729df4dba04c..d71a131b6654 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14310,19 +14310,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Cocoa;
   };
 
-  greetd = recurseIntoAttrs (
-    {
-      greetd = callPackage ../applications/display-managers/greetd { };
-      gtkgreet = callPackage ../applications/display-managers/greetd/gtkgreet.nix { };
-      regreet = callPackage ../applications/display-managers/greetd/regreet.nix { };
-      tuigreet = callPackage ../applications/display-managers/greetd/tuigreet.nix { };
-      wlgreet = callPackage ../applications/display-managers/greetd/wlgreet.nix { };
-    }
-    // lib.optionalAttrs config.allowAliases {
-      dlm = throw "greetd.dlm has been removed as it is broken and abandoned upstream"; # Added 2024-07-15
-    }
-  );
-
   goldendict = libsForQt5.callPackage ../applications/misc/goldendict { };
   goldendict-ng = qt6Packages.callPackage ../applications/misc/goldendict-ng { };
 
