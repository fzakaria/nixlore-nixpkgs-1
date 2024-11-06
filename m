From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] wrapland: init at 0.602.0
Date: Wed, 06 Nov 2024 12:47:27 +0000
Message-ID: <354009.patch.511b8f492085@nixpkgs.nixlore.dev>
In-Reply-To: <354009@nixpkgs.nixlore.dev>
References: <354009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354009/commits/511b8f492085f5b88744371a3f4df1349a785652
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wr/wrapland/package.nix | 48 ++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/wr/wrapland/package.nix

diff --git a/pkgs/by-name/wr/wrapland/package.nix b/pkgs/by-name/wr/wrapland/package.nix
new file mode 100644
index 000000000000..045e00a01520
--- /dev/null
+++ b/pkgs/by-name/wr/wrapland/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  pkg-config,
+  wayland-scanner,
+  kdePackages,
+
+  wayland,
+  microsoft-gsl,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wrapland";
+  version = "0.602.0";
+
+  src = fetchFromGitHub {
+    owner = "winft";
+    repo = "wrapland";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-1e756nGuUwq96WCLHS/BB/dG2cYcFjpEOWKmSw1PAPk=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    wayland-scanner
+    kdePackages.extra-cmake-modules
+    kdePackages.wrapQtAppsHook
+  ];
+
+  buildInputs = with kdePackages; [
+    qtbase
+    wayland-protocols
+    wayland
+    microsoft-gsl
+  ];
+
+  meta = {
+    description = "Qt/C++ library wrapping libwayland";
+    homepage = "https://github.com/winft/wrapland";
+    license = with lib.licenses; [ lgpl2Only ];
+    maintainers = with lib.maintainers; [ pluiedev ];
+    platforms = lib.platforms.linux;
+  };
+})
