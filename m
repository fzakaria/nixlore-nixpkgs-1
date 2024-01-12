From: "Chuang Zhu" <git@chuang.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iio-oscilloscope: init at 0.17
Date: Fri, 12 Jan 2024 14:55:23 +0000
Message-ID: <280521.patch.b2aa67fb8190@nixpkgs.nixlore.dev>
In-Reply-To: <280521@nixpkgs.nixlore.dev>
References: <280521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280521/commits/b2aa67fb819036d3c796fd5c2e343733356a522d
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ii/iio-oscilloscope/package.nix | 70 ++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/ii/iio-oscilloscope/package.nix

diff --git a/pkgs/by-name/ii/iio-oscilloscope/package.nix b/pkgs/by-name/ii/iio-oscilloscope/package.nix
new file mode 100644
index 000000000000..15a6d16e1973
--- /dev/null
+++ b/pkgs/by-name/ii/iio-oscilloscope/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  wrapGAppsHook3,
+  libiio,
+  glib,
+  gtk3,
+  gtkdatabox,
+  matio,
+  fftw,
+  libxml2,
+  curl,
+  jansson,
+  enable9361 ? true,
+  libad9361,
+# enable9166 ? true,
+# libad9166,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "iio-oscilloscope";
+  version = "0.17";
+
+  src = fetchFromGitHub {
+    owner = "analogdevicesinc";
+    repo = finalAttrs.pname;
+    rev = "v${finalAttrs.version}-master";
+    hash = "sha256-wCeOLAkrytrBaXzUbNu8z2Ayz44M+b+mbyaRoWHpZYU=";
+  };
+
+  postPatch = ''
+    # error: 'idx' may be used uninitialized
+    substituteInPlace plugins/lidar.c --replace-fail "int i, j, idx;" "int i, j, idx = 0;"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    libiio
+    glib
+    gtk3
+    gtkdatabox
+    matio
+    fftw
+    libxml2
+    curl
+    jansson
+  ] ++ lib.optional enable9361 libad9361;
+
+  cmakeFlags = [
+    "-DCMAKE_POLKIT_PREFIX=${placeholder "out"}"
+  ];
+
+  meta = {
+    description = "GTK+ based oscilloscope application for interfacing with various IIO devices";
+    homepage = "https://wiki.analog.com/resources/tools-software/linux-software/iio_oscilloscope";
+    mainProgram = "osc";
+    license = lib.licenses.gpl2Only;
+    changelog = "https://github.com/analogdevicesinc/iio-oscilloscope/releases/tag/v${finalAttrs.version}-master";
+    maintainers = with lib.maintainers; [ chuangzhu ];
+    platforms = lib.platforms.linux;
+  };
+})
