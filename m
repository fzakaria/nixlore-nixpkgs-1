From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] musicus: init at 0.1.0
Date: Thu, 22 May 2025 13:15:31 +0000
Message-ID: <409765.patch.7723601b76fd@nixpkgs.nixlore.dev>
In-Reply-To: <409765@nixpkgs.nixlore.dev>
References: <409765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409765/commits/7723601b76fdf4056b731701033800fb88e406b1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/musicus/package.nix | 73 +++++++++++++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/mu/musicus/package.nix

diff --git a/pkgs/by-name/mu/musicus/package.nix b/pkgs/by-name/mu/musicus/package.nix
new file mode 100644
index 000000000000..d67f47fcbdf2
--- /dev/null
+++ b/pkgs/by-name/mu/musicus/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  blueprint-compiler,
+  wrapGAppsHook4,
+  desktop-file-utils,
+  rustPlatform,
+  cargo,
+  rustc,
+  pkg-config,
+  glib,
+  libadwaita,
+  sqlite,
+  gst_all_1,
+  dbus,
+  openssl,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "musicus";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "johrpan";
+    repo = "musicus";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6+JcgseNgHN7q6v0+gcDmZKA7wr52QVG1lncxNynORU=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-PWqt5G+OjijyAoSj61iUjWBT6bV5d54okF/vm0+hWsA=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    blueprint-compiler
+    wrapGAppsHook4
+    rustPlatform.cargoSetupHook
+    cargo
+    rustc
+    desktop-file-utils
+    pkg-config
+  ];
+
+  buildInputs = [
+    glib
+    libadwaita
+    dbus
+    openssl
+    sqlite
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-bad
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/johrpan/musicus";
+    description = "Classical music player and organizer";
+    mainProgram = "musicus";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ emaryn ];
+  };
+})
