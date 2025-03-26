From: "Michael Evans" <michaelgrahamevans@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] warehouse: init at 2.0.2
Date: Wed, 26 Mar 2025 15:03:16 +0000
Message-ID: <393407.patch.1d2cd5bfbbbf@nixpkgs.nixlore.dev>
In-Reply-To: <393407@nixpkgs.nixlore.dev>
References: <393407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393407/commits/1d2cd5bfbbbfeed118a8a4909c5436bf3de10bea
X-GitHub-Login: michaelgrahamevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/warehouse/package.nix | 72 +++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/wa/warehouse/package.nix

diff --git a/pkgs/by-name/wa/warehouse/package.nix b/pkgs/by-name/wa/warehouse/package.nix
new file mode 100644
index 000000000000..7fd50af13e08
--- /dev/null
+++ b/pkgs/by-name/wa/warehouse/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  blueprint-compiler,
+  desktop-file-utils,
+  fetchFromGitHub,
+  flatpak,
+  flatpak-xdg-utils,
+  glib,
+  gobject-introspection,
+  gtk4,
+  libadwaita,
+  meson,
+  ninja,
+  nix-update-script,
+  pkg-config,
+  python3,
+  stdenv,
+  wrapGAppsHook4,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "warehouse";
+  version = "2.0.2";
+
+  src = fetchFromGitHub {
+    owner = "flattool";
+    repo = "warehouse";
+    tag = finalAttrs.version;
+    hash = "sha256-EcpHFS0EczUDFs0A/7IuNs1082hsuuS0J6wxSq47vaQ=";
+  };
+
+  nativeBuildInputs = [
+    blueprint-compiler
+    desktop-file-utils
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook4
+    gobject-introspection
+  ];
+
+  buildInputs = [
+    flatpak
+    flatpak-xdg-utils
+    glib
+    gtk4
+    libadwaita
+    (python3.withPackages (
+      ps: with ps; [
+        pygobject3
+      ]
+    ))
+  ];
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --suffix PATH : "${lib.makeBinPath [ flatpak-xdg-utils ]}"
+    )
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/flattool/warehouse/releases/tag/${finalAttrs.version}";
+    description = "Manage all things Flatpak";
+    homepage = "https://github.com/flattool/warehouse";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "warehouse";
+    maintainers = with lib.maintainers; [ michaelgrahamevans ];
+    platforms = lib.platforms.linux;
+  };
+})
