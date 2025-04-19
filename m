From: =?utf-8?q?Federico_Dami=C3=A1n_Schonborn?= <federicoschonborn@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluejay: init at 1.0.2
Date: Sat, 19 Apr 2025 01:50:56 +0000
Message-ID: <399921.patch.aeb7bd8ac391@nixpkgs.nixlore.dev>
In-Reply-To: <399921@nixpkgs.nixlore.dev>
References: <399921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399921/commits/aeb7bd8ac3912c028dbb0fa94737ab3eb8c1bfeb
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Federico Damián Schonborn <federicoschonborn@disroot.org>
---
 pkgs/by-name/bl/bluejay/package.nix | 51 +++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/bl/bluejay/package.nix

diff --git a/pkgs/by-name/bl/bluejay/package.nix b/pkgs/by-name/bl/bluejay/package.nix
new file mode 100644
index 000000000000..f702954261e8
--- /dev/null
+++ b/pkgs/by-name/bl/bluejay/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  kdePackages,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bluejay";
+  version = "1.0.2";
+
+  src = fetchFromGitHub {
+    owner = "EbonJaeger";
+    repo = "bluejay";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-mt64v+TccmB/0qV4+EeXbyjPmOM8cDXPV1nIH4FvXSA=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    kdePackages.extra-cmake-modules
+    kdePackages.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    kdePackages.bluez-qt
+    kdePackages.kconfig
+    kdePackages.kcoreaddons
+    kdePackages.kdbusaddons
+    kdePackages.ki18n
+    kdePackages.kirigami
+    kdePackages.kirigami-addons
+    kdePackages.qtbase
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    mainProgram = "bluejay";
+    description = "Bluetooth manager written in Qt";
+    homepage = "https://github.com/EbonJaeger/bluejay";
+    changelog = "https://github.com/EbonJaeger/bluejay/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mpl20;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ federicoschonborn ];
+  };
+})
