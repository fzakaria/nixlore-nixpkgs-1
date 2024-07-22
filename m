From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] previewqt: init at 3.0
Date: Mon, 22 Jul 2024 04:11:38 +0000
Message-ID: <329066.patch.d1877bdca487@nixpkgs.nixlore.dev>
In-Reply-To: <329066@nixpkgs.nixlore.dev>
References: <329066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329066/commits/d1877bdca487b8a6e13dc819f53800a2fc6c7484
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/previewqt/package.nix | 64 +++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/pr/previewqt/package.nix

diff --git a/pkgs/by-name/pr/previewqt/package.nix b/pkgs/by-name/pr/previewqt/package.nix
new file mode 100644
index 000000000000..f493f6ec3dab
--- /dev/null
+++ b/pkgs/by-name/pr/previewqt/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  vips,
+  resvg,
+  mpv,
+  libraw,
+  imagemagick,
+  libdevil,
+  stdenv,
+  fetchFromGitLab,
+  cmake,
+  libarchive,
+  qt6Packages,
+  extra-cmake-modules,
+  exiv2,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "previewqt";
+  version = "3.0";
+
+  src = fetchFromGitLab {
+    owner = "lspies";
+    repo = "previewqt";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-cDtqgezKGgSdhw8x1mM4cZ0H3SfUPEyWP6rRD+kRwXc=";
+  };
+
+  # can't find qtquick3d
+  strictDeps = false;
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+    qt6Packages.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    exiv2
+    imagemagick
+    qt6Packages.poppler
+    qt6Packages.qtmultimedia
+    qt6Packages.qtquick3d
+    qt6Packages.qtsvg
+    qt6Packages.qttools
+    qt6Packages.qtwebengine
+    libarchive
+    libdevil
+    libraw
+    mpv
+    resvg
+    vips
+  ];
+
+  meta = {
+    description = "Qt-based file previewer";
+    homepage = "https://photoqt.org/previewqt";
+    changelog = "https://gitlab.com/lspies/previewqt/-/blob/v${version}/CHANGELOG";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ eclairevoyant ];
+    mainProgram = "previewqt";
+    platforms = lib.platforms.linux;
+  };
+}
