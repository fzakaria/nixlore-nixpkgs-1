From: "Soispha" <soispha@vhack.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xdg-desktop-portal-termfilechooser: init at 0-unstable-2021-07-14
Date: Fri, 29 Dec 2023 12:47:21 +0000
Message-ID: <277531.patch.edd34bced4b7@nixpkgs.nixlore.dev>
In-Reply-To: <277531@nixpkgs.nixlore.dev>
References: <277531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277531/commits/edd34bced4b70338c2edf9acbfab8e0eaab24e56
X-GitHub-Login: soispha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: nani8ot git@wiedemer.xyz
---
 .../package.nix                               | 90 +++++++++++++++++++
 1 file changed, 90 insertions(+)
 create mode 100644 pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix

diff --git a/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix
new file mode 100644
index 000000000000..76d8c94a59b3
--- /dev/null
+++ b/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix
@@ -0,0 +1,90 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  makeWrapper,
+  fetchpatch,
+  meson,
+  ninja,
+  pkg-config,
+  wayland-protocols,
+  wayland-scanner,
+  inih,
+  libdrm,
+  mesa,
+  scdoc,
+  systemd,
+  wayland,
+}:
+
+stdenv.mkDerivation {
+  pname = "xdg-desktop-portal-termfilechooser";
+  version = "0-unstable-2021-07-14";
+
+  src = fetchFromGitHub {
+    owner = "GermainZ";
+    repo = "xdg-desktop-portal-termfilechooser";
+    rev = "71dc7ab06751e51de392b9a7af2b50018e40e062";
+    hash = "sha256-645hoLhQNncqfLKcYCgWLbSrTRUNELh6EAdgUVq3ypM=";
+  };
+
+  strictDeps = true;
+
+  depsBuildBuild = [ pkg-config ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    scdoc
+    wayland-scanner
+    makeWrapper
+  ];
+
+  buildInputs = [
+    inih
+    libdrm
+    mesa
+    systemd
+    wayland
+    wayland-protocols
+  ];
+
+  mesonFlags = [
+    (lib.mesonOption "sd-bus-provider" "libsystemd")
+    (lib.mesonOption "sysconfdir" "/etc")
+  ];
+
+  patches = [
+    # Allow using the default version, by removing hard-coded paths in the ranger wrapper
+    # https://github.com/GermainZ/xdg-desktop-portal-termfilechooser/pull/9
+    (fetchpatch {
+      name = "dont_hardcode_kitty.patch";
+      url = "https://github.com/GermainZ/xdg-desktop-portal-termfilechooser/commit/af0ae142f54dbf9b480b5c886bfb1319cd6ff25b.patch";
+      hash = "sha256-AgLetBd9sP3G3OPpweVA0Qp9njfPVFXJi4m/rZsSxJc=";
+    })
+    (fetchpatch {
+      name = "dont_hardcode_ranger.patch";
+      url = "https://github.com/GermainZ/xdg-desktop-portal-termfilechooser/commit/4e0db3d4c1639582420847393884ca6bb990cfe5.patch";
+      hash = "sha256-jMNVcwm6zEdOvaTRbw5bfaJ2sLuxfuk7+6DlB1HOkYo=";
+    })
+  ];
+
+  postPatch = ''
+    # Allow using ranger out of the box without any configuration.
+    substituteInPlace src/core/config.c \
+      --replace-fail '"/usr/share/xdg-desktop-portal-termfilechooser/ranger-wrapper.sh"' '"${placeholder "out"}/share/xdg-desktop-portal-termfilechooser/ranger-wrapper.sh"'
+
+    # Fix comparison between char and int
+    substituteInPlace src/filechooser/filechooser.c \
+      --replace-fail 'char cr' 'int cr'
+  '';
+
+  meta = {
+    homepage = "https://github.com/GermainZ/xdg-desktop-portal-termfilechooser";
+    description = "Xdg-desktop-portal backend for wlroots and the likes of ranger";
+    maintainers = with lib.maintainers; [ soispha ];
+    platforms = lib.platforms.linux;
+    license = lib.licenses.mit;
+  };
+}
