From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] showtime: init at 46.3
Date: Sat, 08 Jun 2024 06:27:03 +0000
Message-ID: <318197.patch.fd56a80fbeef@nixpkgs.nixlore.dev>
In-Reply-To: <318197@nixpkgs.nixlore.dev>
References: <318197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318197/commits/fd56a80fbeef53f3465dbdb7189ecba07c3a9905
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/showtime/package.nix | 68 ++++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/sh/showtime/package.nix

diff --git a/pkgs/by-name/sh/showtime/package.nix b/pkgs/by-name/sh/showtime/package.nix
new file mode 100644
index 000000000000..1411121c0751
--- /dev/null
+++ b/pkgs/by-name/sh/showtime/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitLab,
+  appstream,
+  blueprint-compiler,
+  desktop-file-utils,
+  glib,
+  gobject-introspection,
+  gst_all_1,
+  libadwaita,
+  meson,
+  ninja,
+  pkg-config,
+  wrapGAppsHook4,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "showtime";
+  version = "46.3";
+  pyproject = false;
+
+  src = fetchFromGitLab {
+    group = "GNOME";
+    owner = "Incubator";
+    repo = "showtime";
+    rev = "refs/tags/${version}";
+    hash = "sha256-0qT62VoodRcrxYNTtZk+KqxzhflxFU/HPtj2u0wRSH0=";
+    domain = "gitlab.gnome.org";
+  };
+
+  nativeBuildInputs = [
+    appstream
+    blueprint-compiler
+    desktop-file-utils
+    glib # for `glib-compile-schemas`
+    gobject-introspection
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-bad
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-rs
+    gst_all_1.gst-plugins-ugly
+    libadwaita
+  ];
+
+  dependencies = with python3Packages; [ pygobject3 ];
+
+  dontWrapGApps = true;
+  makeWrapperArgs = [ "\${gappsWrapperArgs[@]}" ];
+
+  pythonImportsCheck = [ "showtime" ];
+
+  meta = {
+    description = "Watch without distraction";
+    homepage = "https://apps.gnome.org/Showtime";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ getchoo ];
+    mainProgram = "showtime";
+  };
+}
