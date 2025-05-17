From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] casilda: init at 0.2.0-unstable-2025-03-24
Date: Sat, 17 May 2025 13:32:10 +0000
Message-ID: <407958.patch.e2aca927512f@nixpkgs.nixlore.dev>
In-Reply-To: <407958@nixpkgs.nixlore.dev>
References: <407958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407958/commits/e2aca927512f9cb92709b197004475937ccb1bfd
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/casilda/package.nix | 80 +++++++++++++++++++++++++++++
 1 file changed, 80 insertions(+)
 create mode 100644 pkgs/by-name/ca/casilda/package.nix

diff --git a/pkgs/by-name/ca/casilda/package.nix b/pkgs/by-name/ca/casilda/package.nix
new file mode 100644
index 000000000000..3b702edeb455
--- /dev/null
+++ b/pkgs/by-name/ca/casilda/package.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  fetchpatch,
+  meson,
+  ninja,
+  pkg-config,
+  gobject-introspection,
+  glib,
+  gtk4,
+  wayland-protocols,
+  libepoxy,
+  wayland,
+  wayland-scanner,
+  wlroots_0_18,
+  libxkbcommon,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "casilda";
+  version = "0.2.0";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "jpu";
+    repo = "casilda";
+    tag = finalAttrs.version;
+    hash = "sha256-wTYx4Wj8u52+yNc/A5Lg0zqmhKh8X0q99e+TilpUrC4=";
+  };
+
+  patches = [
+    # Fix missing clock_gettime function
+    # https://gitlab.gnome.org/jpu/casilda/-/merge_requests/4
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/jpu/casilda/-/commit/dcebb8e67d6dc7c47332d1c76a1d5bf60eaee7b1.patch";
+      hash = "sha256-l3zu29PPRwzDuoeoqUs4Gi3JziyZ9vDdqvRfz7GQ4Sw=";
+    })
+  ];
+
+  depsBuildBuild = [
+    pkg-config
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    gobject-introspection
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    libepoxy
+    glib
+    wayland-protocols
+    wayland # for wayland-server
+    libxkbcommon
+  ];
+
+  propagatedBuildInputs = [
+    gtk4
+    wlroots_0_18 # todo: move to buildInputs after https://gitlab.gnome.org/jpu/casilda/-/merge_requests/7
+  ];
+
+  strictDeps = true;
+
+  meta = {
+    homepage = "https://gitlab.gnome.org/jpu/casilda";
+    description = "Simple Wayland compositor widget for Gtk 4 which can be used to embed other processes windows in Gtk 4 application";
+    maintainers = with lib.maintainers; [ emaryn ];
+    license = lib.licenses.lgpl21Plus;
+    platforms = lib.platforms.unix;
+  };
+})
