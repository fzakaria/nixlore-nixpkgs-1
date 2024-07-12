From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inspector: init at 0.2.0
Date: Fri, 12 Jul 2024 11:29:26 +0000
Message-ID: <326535.patch.99c7aa5f0af6@nixpkgs.nixlore.dev>
In-Reply-To: <326535@nixpkgs.nixlore.dev>
References: <326535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326535/commits/99c7aa5f0af6cb20037343080dfd5172384f168e
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inspector/package.nix | 67 +++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/in/inspector/package.nix

diff --git a/pkgs/by-name/in/inspector/package.nix b/pkgs/by-name/in/inspector/package.nix
new file mode 100644
index 000000000000..228ba57a4fad
--- /dev/null
+++ b/pkgs/by-name/in/inspector/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  gobject-introspection,
+  wrapGAppsHook4,
+  desktop-file-utils,
+  libadwaita,
+  util-linux,
+  pciutils,
+  usbutils,
+  coreutils,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "inspector";
+  version = "0.2.0";
+  pyproject = false; # Built with meson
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
+    pkg-config
+    gobject-introspection
+    wrapGAppsHook4
+    desktop-file-utils
+  ];
+
+  buildInputs = [ libadwaita ];
+
+  dependencies = with python3Packages; [ pygobject3 ];
+
+  dontWrapGApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=(
+      ''${gappsWrapperArgs[@]}
+      --prefix PATH : ${
+        lib.makeBinPath [
+          util-linux # lscpu lsmem lsblk
+          pciutils # lspci
+          usbutils # lsusb
+          coreutils # uname
+        ]
+      }
+    )
+  '';
+
+  meta = {
+    description = "Libadwaita wrapper for various cli commands giving information about your system";
+    homepage = "https://github.com/Nokse22/inspector";
+    license = with lib.licenses; [ gpl3Plus cc0 ];
+    mainProgram = "inspector";
+    maintainers = with lib.maintainers; [ aleksana ];
+    platforms = lib.platforms.linux;
+  };
+}
