From: "xyven1" <git@xyven.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] dronecan-gui-tool: init at 1.2.28-unstable-2025-06-17
Date: Sun, 12 May 2024 01:23:48 +0000
Message-ID: <310975.patch.450bd294f993@nixpkgs.nixlore.dev>
In-Reply-To: <310975@nixpkgs.nixlore.dev>
References: <310975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310975/commits/450bd294f993d2a70f29713699ffcfd61b01bffc
X-GitHub-Login: xyven1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/dronecan-gui-tool/package.nix | 79 +++++++++++++++++++
 1 file changed, 79 insertions(+)
 create mode 100644 pkgs/by-name/dr/dronecan-gui-tool/package.nix

diff --git a/pkgs/by-name/dr/dronecan-gui-tool/package.nix b/pkgs/by-name/dr/dronecan-gui-tool/package.nix
new file mode 100644
index 000000000000..4c9699a2aa1a
--- /dev/null
+++ b/pkgs/by-name/dr/dronecan-gui-tool/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  libsForQt5,
+  imagemagick,
+  iproute2,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "dronecan-gui-tool";
+  version = "1.2.28-unstable-2025-06-17";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "dronecan";
+    repo = "gui_tool";
+    rev = "7186245ab6678c13841e57795309d414fa1e35b8";
+    sha256 = "sha256-H/rDCIde3cS/NcJ1Z5404t0tePxCO1tMRb2ke0NDfXo=";
+  };
+
+  nativeBuildInputs = [
+    libsForQt5.wrapQtAppsHook
+    imagemagick
+  ];
+
+  build-system = with python3Packages; [
+    install-freedesktop
+    setuptools-git
+    wheel
+  ];
+
+  dependencies =
+    (with python3Packages; [
+      dronecan
+      easywebdav
+      intelhex
+      ipykernel
+      jupyter-client
+      numpy
+      pygments
+      pymavlink
+      pymonocypher
+      pyqt5
+      pyqtgraph
+      pyserial
+      pyyaml
+      qtawesome
+      qtconsole
+      qtpy
+      qtwidgets
+      setuptools
+      traitlets
+    ])
+    ++ [
+      iproute2
+    ];
+
+  dontWrapQtApps = true;
+
+  postInstall = ''
+    convert icons/logo.ico icons/dronecan_gui_tool.png
+    mv $out/share/applications/DroneCAN\ GUI\ Tool.desktop $out/share/applications/dronecan_gui_tool.desktop
+    substituteInPlace $out/share/applications/dronecan_gui_tool.desktop \
+      --replace "Exec=/dronecan_gui_tool-${version}.data/scripts/dronecan_gui_tool" "Exec=dronecan_gui_tool"
+    install -Dm644 icons/dronecan_gui_tool-0.png $out/share/icons/hicolor/256x256/apps/dronecan_gui_tool.png
+  '';
+
+  preFixup = ''
+    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+  '';
+
+  meta = {
+    description = "Graphical application for DroneCAN bus management and diagnostics";
+    mainProgram = "dronecan_gui_tool";
+    homepage = "https://github.com/dronecan/gui_tool";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ xyven1 ];
+  };
+}
