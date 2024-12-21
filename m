From: "kolaente" <k@knt.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hyprland-qtutils: init at 0.1.1
Date: Sat, 21 Dec 2024 14:26:23 +0000
Message-ID: <367113.patch.b74a56e2acce@nixpkgs.nixlore.dev>
In-Reply-To: <367113@nixpkgs.nixlore.dev>
References: <367113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367113/commits/b74a56e2acce8fe88a575287a20ac196d8d01938
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprland-qtutils/package.nix | 49 ++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/hy/hyprland-qtutils/package.nix

diff --git a/pkgs/by-name/hy/hyprland-qtutils/package.nix b/pkgs/by-name/hy/hyprland-qtutils/package.nix
new file mode 100644
index 000000000000..e9a6d8d29e6a
--- /dev/null
+++ b/pkgs/by-name/hy/hyprland-qtutils/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  gcc14Stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  hyprutils,
+  pciutils,
+  qt6,
+}:
+let
+  inherit (lib.strings) makeBinPath;
+in
+gcc14Stdenv.mkDerivation (finalAttrs: {
+  pname = "hyprland-qtutils";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "hyprwm";
+    repo = "hyprland-qtutils";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Zp2cQOo1D7WH7ml5nV7mLyto0l19gTaWnbDb6zty1Qs=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    hyprutils
+    qt6.qtbase
+    qt6.qtsvg
+    qt6.qtwayland
+  ];
+
+  preFixup = ''
+    qtWrapperArgs+=(--prefix PATH : "${makeBinPath [ pciutils ]}")
+  '';
+
+  meta = {
+    description = "Hyprland QT/qml utility apps";
+    homepage = "https://github.com/hyprwm/hyprland-qtutils";
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.fufexan ];
+    platforms = lib.platforms.linux;
+  };
+})
