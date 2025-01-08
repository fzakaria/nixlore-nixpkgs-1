From: "Donovan Glover" <donovan@dglover.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pfs: init at 0.0.1
Date: Wed, 08 Jan 2025 02:39:51 +0000
Message-ID: <372010.patch.0356efabbc02@nixpkgs.nixlore.dev>
In-Reply-To: <372010@nixpkgs.nixlore.dev>
References: <372010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372010/commits/0356efabbc02ea59c0da58cde46f0cf0ed0c1374
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required for xdg-desktop-portal-phosh.

https://gitlab.gnome.org/guidog/pfs
---
 pkgs/by-name/pf/pfs/package.nix | 67 +++++++++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/pf/pfs/package.nix

diff --git a/pkgs/by-name/pf/pfs/package.nix b/pkgs/by-name/pf/pfs/package.nix
new file mode 100644
index 000000000000..e6e1399d51bb
--- /dev/null
+++ b/pkgs/by-name/pf/pfs/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  cargo,
+  meson,
+  ninja,
+  pkg-config,
+  rustPlatform,
+  rustc,
+  wrapGAppsHook4,
+  cairo,
+  desktop-file-utils, # for update-desktop-database
+  gdk-pixbuf,
+  glib,
+  gtk4,
+  libadwaita,
+  pango,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pfs";
+  version = "0.0.1";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "guidog";
+    repo = "pfs";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-M4SNtGQJIduK87tNsiX7GZeXa5BEfRSxo1cNvXKeVZ0=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoTarball {
+    src = finalAttrs.src;
+    name = "${finalAttrs.pname}-${finalAttrs.version}";
+    hash = "sha256-PBM6Gvpp8u70Sqnur6i5+WtG+hiluepgbyAnnxmANE4=";
+  };
+
+  nativeBuildInputs = [
+    cargo
+    meson
+    ninja
+    pkg-config
+    rustPlatform.cargoSetupHook
+    rustc
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    cairo
+    desktop-file-utils
+    gdk-pixbuf
+    glib
+    gtk4
+    libadwaita
+    pango
+  ];
+
+  meta = {
+    description = "File chooser widget in Rust using gtk-rs and libadwaita (PhoshFileSelector)";
+    homepage = "https://gitlab.gnome.org/guidog/pfs";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ donovanglover ];
+    mainProgram = "pfs-demo";
+    platforms = lib.platforms.linux;
+  };
+})
