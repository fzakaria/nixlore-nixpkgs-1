From: "Neurofibromin" <125222560+Neurofibromin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mfaomp: init at 0.4.3
Date: Sat, 07 Jun 2025 14:48:39 +0000
Message-ID: <414760.patch.6c0dee3d65c4@nixpkgs.nixlore.dev>
In-Reply-To: <414760@nixpkgs.nixlore.dev>
References: <414760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414760/commits/6c0dee3d65c4c02f935b7d42af3422a2022a59c8
X-GitHub-Login: Neurofibromin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mf/mfaomp/package.nix | 51 ++++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/mf/mfaomp/package.nix

diff --git a/pkgs/by-name/mf/mfaomp/package.nix b/pkgs/by-name/mf/mfaomp/package.nix
new file mode 100644
index 000000000000..967c771c20f9
--- /dev/null
+++ b/pkgs/by-name/mf/mfaomp/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  qt6,
+  libvlc,
+  libvlcpp,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mfaomp";
+  version = "0.4.3";
+
+  src = fetchFromGitHub {
+    owner = "Neurofibromin";
+    repo = "mfaomp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-b8eIG5UC1i4yfHSStNwhgIttTS+g511RmFJ5OYxeYvM=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtmultimedia
+    qt6.qtwebengine
+    qt6.qtsvg
+    libvlc
+    libvlcpp
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "USE_SYSTEM_PROVIDED_LIBVLCPP" true)
+    (lib.cmakeBool "USE_FETCHED_LIBVLCPP" false)
+  ];
+
+  meta = {
+    description = "Multiple Files At Once Media Player";
+    homepage = "https://github.com/Neurofibromin/mfaomp";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ neurofibromin ];
+    platforms = lib.platforms.linux;
+    mainProgram = "mfaomp";
+  };
+})
