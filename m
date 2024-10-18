From: "mksafavi" <mksafavi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inspector: init at 0.2.0
Date: Fri, 18 Oct 2024 23:28:22 +0000
Message-ID: <349656.patch.b01da391b7e5@nixpkgs.nixlore.dev>
In-Reply-To: <349656@nixpkgs.nixlore.dev>
References: <349656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349656/commits/b01da391b7e51feeca65d428ff16570f1249fc29
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inspector/package.nix | 67 +++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/in/inspector/package.nix

diff --git a/pkgs/by-name/in/inspector/package.nix b/pkgs/by-name/in/inspector/package.nix
new file mode 100644
index 000000000000..c9d0957f7225
--- /dev/null
+++ b/pkgs/by-name/in/inspector/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  gettext,
+  wrapGAppsHook4,
+  desktop-file-utils,
+  gobject-introspection,
+  libadwaita,
+  python3Packages,
+  iproute2,
+  util-linux,
+  coreutils,
+  usbutils,
+  pciutils,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "inspector";
+  version = "0.2.0";
+  format = "other";
+
+  src = fetchFromGitHub {
+    owner = "Nokse22";
+    repo = "inspector";
+    rev = "v${version}";
+    hash = "sha256-tjQCF2Tyv7/NWgrwHu+JPpnLECfDmQS77EVLBt+cRTs=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    gettext
+    wrapGAppsHook4
+    desktop-file-utils
+    gobject-introspection
+  ];
+
+  buildInputs = [
+    libadwaita
+  ];
+
+  dependencies = [
+    python3Packages.pygobject3
+    iproute2
+    util-linux
+    coreutils
+    usbutils
+    pciutils
+  ];
+
+  strictDeps = true;
+
+  meta = {
+    homepage = "https://github.com/Nokse22/inspector";
+    description = "Gtk4 Libadwaita wrapper for various system info cli commands";
+    license = with lib.licenses; [
+      gpl3Plus
+      cc0
+    ];
+    platforms = lib.platforms.linux;
+    mainProgram = "inspector";
+    maintainers = with lib.maintainers; [ mksafavi ];
+  };
+}
