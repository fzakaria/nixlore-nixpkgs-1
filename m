From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] touche: init at 2.0.14
Date: Thu, 12 Dec 2024 19:20:45 +0000
Message-ID: <364692.patch.25b756da95ef@nixpkgs.nixlore.dev>
In-Reply-To: <364692@nixpkgs.nixlore.dev>
References: <364692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364692/commits/25b756da95ef4530ad179dcde34ea8b462db0bd4
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/touche/package.nix | 93 ++++++++++++++++++++++++++++++
 1 file changed, 93 insertions(+)
 create mode 100644 pkgs/by-name/to/touche/package.nix

diff --git a/pkgs/by-name/to/touche/package.nix b/pkgs/by-name/to/touche/package.nix
new file mode 100644
index 000000000000..d983cb642d7f
--- /dev/null
+++ b/pkgs/by-name/to/touche/package.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchNpmDeps,
+
+  meson,
+  ninja,
+  pkg-config,
+  nodejs,
+  npmHooks,
+  desktop-file-utils,
+  appstream-glib,
+  gjs,
+  gobject-introspection,
+  glib,
+  gtk3,
+  python3,
+  wrapGAppsHook4,
+
+  libadwaita,
+  xorg,
+
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "touche";
+  version = "2.0.14";
+
+  src = fetchFromGitHub {
+    owner = "JoseExposito";
+    repo = "touche";
+    tag = finalAttrs.version;
+    hash = "sha256-yRZeVN6KW/FA4Z6Aa3EnvqE9TKEC2tEhFQFkmqMUm3E=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    nodejs
+    npmHooks.npmConfigHook
+    desktop-file-utils # `desktop-file-validate`, `update-desktop-database`
+    appstream-glib # `appstream-util`
+    gjs
+    gobject-introspection
+    glib # `glib-compile-schemas`
+    gtk3 # `gtk-update-icon-cache`
+    python3
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    libadwaita
+    xorg.libX11
+  ];
+
+  npmDeps = fetchNpmDeps {
+    pname = "touche-npm-deps";
+    inherit (finalAttrs) version src;
+    hash = "sha256-zm6nP7789rDcXqcDKS9z8XIoAlhCzKdscPSueL79dTM=";
+  };
+
+  preConfigure = ''
+    patchShebangs bundle/scripts
+  '';
+
+  # GJS uses the invocation name to add gresource files
+  # - https://gitlab.gnome.org/GNOME/gjs/-/blob/6aca7b50785fa1638f144b17060870d721e3f65a/modules/script/package.js#L159
+  # - https://gitlab.gnome.org/GNOME/gjs/-/blob/6aca7b50785fa1638f144b17060870d721e3f65a/modules/script/package.js#L37
+  # To work around this, we manually set the name
+  preFixup =
+    let
+      fullName = "com.github.joseexposito.touche";
+    in
+    ''
+      sed -i "1 a imports.package._findEffectiveEntryPointName = () => '${fullName}';" $out/bin/${fullName}
+
+      # Also provide a symlink for easier CLI use
+      ln -s $out/bin/${fullName} $out/bin/touche
+    '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Desktop application to configure Touchégg";
+    homepage = "https://github.com/JoseExposito/touche";
+    license = with lib.licenses; [ gpl3Plus ];
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ pluiedev ];
+    mainProgram = "touche";
+  };
+})
