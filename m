From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] concessio: init at 0.1.9
Date: Thu, 12 Dec 2024 09:55:07 +0000
Message-ID: <364529.patch.9199222454d5@nixpkgs.nixlore.dev>
In-Reply-To: <364529@nixpkgs.nixlore.dev>
References: <364529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364529/commits/9199222454d50e9d6ae61447a4c6c446afdb984b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 91074abb2dd96f5a1117784fe07be0bddfadc170)
---
 pkgs/by-name/co/concessio/package.nix | 66 +++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/co/concessio/package.nix

diff --git a/pkgs/by-name/co/concessio/package.nix b/pkgs/by-name/co/concessio/package.nix
new file mode 100644
index 000000000000..803182fc4686
--- /dev/null
+++ b/pkgs/by-name/co/concessio/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenv,
+  desktop-file-utils,
+  fetchFromGitHub,
+  gjs,
+  glib,
+  gobject-introspection,
+  gtk4,
+  libadwaita,
+  meson,
+  ninja,
+  nix-update-script,
+  pkg-config,
+  wrapGAppsHook4,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "concessio";
+  version = "0.1.9";
+
+  src = fetchFromGitHub {
+    owner = "ronniedroid";
+    repo = "concessio";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-XH+4oEZSKa6lAS0zXxdlCsVJcGDglKSgaD+zoRM6Pws=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    desktop-file-utils
+    gjs
+    glib # For `glib-compile-schema`
+    gobject-introspection
+    gtk4 # For `gtk-update-icon-cache`
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    gjs
+    libadwaita
+  ];
+
+  # gjs uses the invocation name to add gresource files
+  # to get around this, we set the entry point name manually
+  preFixup = ''
+    sed -i "1 a imports.package._findEffectiveEntryPointName = () => 'io.github.ronniedroid.concessio';" $out/bin/io.github.ronniedroid.concessio
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Understand File Permissions";
+    homepage = "https://github.com/ronniedroid/concessio";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ getchoo ];
+    mainProgram = "io.github.ronniedroid.concessio";
+    platforms = lib.intersectLists lib.platforms.linux gjs.meta.platforms;
+  };
+})
