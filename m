From: "Donovan Glover" <donovan@dglover.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xdg-desktop-portal-phosh: init at 0.44.0
Date: Wed, 08 Jan 2025 02:39:52 +0000
Message-ID: <372010.patch.3b348e8a65d7@nixpkgs.nixlore.dev>
In-Reply-To: <372010@nixpkgs.nixlore.dev>
References: <372010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372010/commits/3b348e8a65d762c81d7627b84e9d2d2b5f97d1da
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/guidog/xdg-desktop-portal-phosh
---
 .../xd/xdg-desktop-portal-phosh/package.nix   | 56 +++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/xd/xdg-desktop-portal-phosh/package.nix

diff --git a/pkgs/by-name/xd/xdg-desktop-portal-phosh/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-phosh/package.nix
new file mode 100644
index 000000000000..004a66b6cdb3
--- /dev/null
+++ b/pkgs/by-name/xd/xdg-desktop-portal-phosh/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  meson,
+  ninja,
+  pkg-config,
+  fontconfig,
+  glib,
+  gnome-desktop,
+  gsettings-desktop-schemas,
+  gtk4,
+  libadwaita,
+  pfs,
+  xdg-desktop-portal,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xdg-desktop-portal-phosh";
+  version = "0.44.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "guidog";
+    repo = "xdg-desktop-portal-phosh";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/V5ctHAuW4O+hnC0X6WEW53CI0pvLPpxuVOVavl0LSc=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    fontconfig
+    glib
+    gnome-desktop
+    gsettings-desktop-schemas
+    gtk4
+    libadwaita
+    pfs
+    xdg-desktop-portal
+  ];
+
+  meta = {
+    description = "Backend implementation for xdg-desktop-portal using GTK/GNOME/Phosh";
+    homepage = "https://gitlab.gnome.org/guidog/xdg-desktop-portal-phosh";
+    changelog = "https://gitlab.gnome.org/guidog/xdg-desktop-portal-phosh/-/blob/${finalAttrs.src.tag}/NEWS";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ donovanglover ];
+    mainProgram = "xdg-desktop-portal-phosh";
+    platforms = lib.platforms.linux;
+  };
+})
