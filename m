From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-commander: init at 1.18.1-unstable-2024-10-18
Date: Mon, 21 Oct 2024 12:43:16 +0000
Message-ID: <350231.patch.f32ef08b48bf@nixpkgs.nixlore.dev>
In-Reply-To: <350231@nixpkgs.nixlore.dev>
References: <350231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350231/commits/f32ef08b48bf3faf504c57d1588139cf9fbf7ded
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnome-commander/package.nix | 78 +++++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 pkgs/by-name/gn/gnome-commander/package.nix

diff --git a/pkgs/by-name/gn/gnome-commander/package.nix b/pkgs/by-name/gn/gnome-commander/package.nix
new file mode 100644
index 000000000000..4de7e5f1e051
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-commander/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  meson,
+  ninja,
+  pkg-config,
+  flex,
+  itstool,
+  rustPlatform,
+  rustc,
+  cargo,
+  wrapGAppsHook4,
+  desktop-file-utils,
+  exiv2,
+  libgsf,
+  taglib,
+  poppler,
+  samba,
+  gtest,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gnome-commander";
+  version = "1.18.1-unstable-2024-10-18";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "GNOME";
+    repo = "gnome-commander";
+    rev = "28dadb1ef9342bb1a5f9a65b1a5bf3bd80e3d30a";
+    hash = "sha256-DxsZJht+PD3vY5vc1vzpRD8FHBPKcjK4qfke5nhvHS0=";
+  };
+
+  # hard-coded schema paths
+  postPatch = ''
+    substituteInPlace src/gnome-cmd-data.cc plugins/fileroller/file-roller-plugin.cc \
+      --replace-fail \
+        '/share/glib-2.0/schemas' \
+        '/share/gsettings-schemas/${finalAttrs.finalPackage.name}/glib-2.0/schemas'
+  '';
+
+  cargoDeps = rustPlatform.fetchCargoTarball {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-Nx/e2H9NxCTj62xVDlKTpPdjlxAx2YAcQJh1kHByrd4=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    flex
+    itstool
+    rustPlatform.cargoSetupHook
+    rustc
+    cargo
+    wrapGAppsHook4
+    desktop-file-utils
+  ];
+
+  buildInputs = [
+    exiv2
+    libgsf
+    taglib
+    poppler
+    samba
+    gtest
+  ];
+
+  meta = {
+    description = "Fast and powerful twin-panel file manager for the Linux desktop";
+    homepage = "https://gcmd.github.io";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "gnome-commander";
+    maintainers = with lib.maintainers; [ aleksana ];
+    platforms = lib.platforms.linux;
+  };
+})
