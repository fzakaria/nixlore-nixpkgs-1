From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diodon: init at 1.13.0
Date: Sun, 29 Dec 2024 11:10:59 +0000
Message-ID: <369078.patch.6d3e783d0136@nixpkgs.nixlore.dev>
In-Reply-To: <369078@nixpkgs.nixlore.dev>
References: <369078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369078/commits/6d3e783d0136c86872ab73ee7a4e5d0b8aae5886
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diodon/package.nix | 65 ++++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/di/diodon/package.nix

diff --git a/pkgs/by-name/di/diodon/package.nix b/pkgs/by-name/di/diodon/package.nix
new file mode 100644
index 000000000000..c65646b31a16
--- /dev/null
+++ b/pkgs/by-name/di/diodon/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  desktop-file-utils,
+  glib,
+  gobject-introspection,
+  gtk3,
+  meson,
+  ninja,
+  pkg-config,
+  vala,
+  wrapGAppsHook3,
+  xvfb-run,
+  libayatana-appindicator,
+  libpeas,
+  libXtst,
+  zeitgeist,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "diodon";
+  version = "1.13.0";
+
+  src = fetchFromGitHub {
+    owner = "diodon-dev";
+    repo = "diodon";
+    tag = finalAttrs.version;
+    hash = "sha256-VCJANasrGmC0jIy8JNNURvmgpL/SLOaVsKo7Pf+X8DQ=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    desktop-file-utils # for `desktop-file-validate`
+    glib # for glib-compile-schemas
+    gobject-introspection # For g-ir-compiler
+    gtk3 # for gtk-update-icon-cache
+    meson
+    ninja
+    pkg-config
+    vala
+    wrapGAppsHook3
+    xvfb-run
+  ];
+
+  buildInputs = [
+    gtk3
+    libayatana-appindicator
+    libpeas
+    libXtst
+    zeitgeist
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Aiming to be the best integrated clipboard manager for the Unity desktop";
+    homepage = "https://launchpad.net/diodon";
+    mainProgram = "diodon";
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ lib.maintainers.sfrijters ];
+    platforms = lib.platforms.unix;
+  };
+})
