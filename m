From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] TODO: spiel-installer: init at 0-unstable-2024-07-25
Date: Sat, 11 Jan 2025 00:18:08 +0000
Message-ID: <372795.patch.d920d7d9aa27@nixpkgs.nixlore.dev>
In-Reply-To: <372795@nixpkgs.nixlore.dev>
References: <372795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372795/commits/d920d7d9aa277c7a577e89cb2eeb0309aa86537d
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if we should even package this.

https://github.com/project-spiel/spiel-installer
---
 pkgs/by-name/sp/spiel-installer/package.nix | 72 +++++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/sp/spiel-installer/package.nix

diff --git a/pkgs/by-name/sp/spiel-installer/package.nix b/pkgs/by-name/sp/spiel-installer/package.nix
new file mode 100644
index 000000000000..c35226c95573
--- /dev/null
+++ b/pkgs/by-name/sp/spiel-installer/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  python3,
+  wrapGAppsHook4,
+  gobject-introspection,
+  desktop-file-utils,
+  glib,
+  gtk4,
+  libadwaita,
+  flatpak,
+  appstream,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "spiel-installer";
+  version = "0-unstable-2024-07-25";
+
+  pyproject = false;
+
+  src = fetchFromGitHub {
+    owner = "project-spiel";
+    repo = "spiel-installer";
+    rev = "f0ef013ee481a8ec148b265efe9c4da4a3004281";
+    hash = "sha256-oCVHOl8HtFSWduQ95flYkvvFXFnwHvdmpAFbND54QUc=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook4
+    gobject-introspection # for setup hook
+    desktop-file-utils
+    glib # for glib-compile-schemas
+    gtk4 # for gtk4-update-icon-cache
+  ];
+
+  buildInputs = [
+    glib
+    gtk4
+    libadwaita
+    flatpak
+    appstream
+  ];
+
+  dependencies = [
+    python3.pkgs.pygobject3
+    python3.pkgs.langcodes
+  ];
+
+  # Prevent double wrapping.
+  dontWrapGApps = true;
+
+  preFixup = ''
+    # Pass GApp environment to Python wrapper.
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  meta = {
+    description = "App to make the installation of Spiel voices easier";
+    homepage = "https://github.com/project-spiel/spiel-installer";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ jtojnar ];
+    mainProgram = "spiel-installer";
+    platforms = lib.platforms.all;
+  };
+}
