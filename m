From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dosage-tracker: init at 1.8.0
Date: Thu, 06 Feb 2025 02:56:12 +0000
Message-ID: <379746.patch.10f75da4c113@nixpkgs.nixlore.dev>
In-Reply-To: <379746@nixpkgs.nixlore.dev>
References: <379746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379746/commits/10f75da4c11396f68e9e13d88a5dccf2f92c0fcc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 54dfe363787bbe367250e9e12a2918471062a306)
---
 pkgs/by-name/do/dosage-tracker/package.nix | 65 ++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/do/dosage-tracker/package.nix

diff --git a/pkgs/by-name/do/dosage-tracker/package.nix b/pkgs/by-name/do/dosage-tracker/package.nix
new file mode 100644
index 000000000000..db912ceca71f
--- /dev/null
+++ b/pkgs/by-name/do/dosage-tracker/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  blueprint-compiler,
+  desktop-file-utils,
+  fetchFromGitHub,
+  gjs,
+  glib,
+  gtk4,
+  libadwaita,
+  libportal,
+  meson,
+  ninja,
+  nix-update-script,
+  wrapGAppsHook4,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dosage";
+  version = "1.8.0";
+
+  src = fetchFromGitHub {
+    owner = "diegopvlk";
+    repo = "Dosage";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-u/HnlnitLJjYxt+LqbhS2DYUDVVBamZCakBym2eNK1c=";
+  };
+
+  # https://github.com/NixOS/nixpkgs/issues/318830
+  postPatch = ''
+    sed -i "1 a imports.package._findEffectiveEntryPointName = () => 'io.github.diegopvlk.Dosage';" src/io.github.diegopvlk.Dosage.in
+  '';
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    blueprint-compiler
+    desktop-file-utils
+    gjs
+    glib # For `glib-compile-schemas`
+    gtk4 # For `gtk-update-icon-theme`
+    meson
+    ninja
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    gjs
+    libadwaita
+    libportal
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Medication tracker for Linux";
+    homepage = "https://github.com/diegopvlk/Dosage";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ getchoo ];
+    mainProgram = "io.github.diegopvlk.Dosage";
+    platforms = lib.platforms.linux;
+  };
+})
