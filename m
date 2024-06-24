From: "wucke13" <wucke13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iio-oscilloscope: init at 0.17
Date: Mon, 24 Jun 2024 20:37:01 +0000
Message-ID: <322262.patch.38d4b288452c@nixpkgs.nixlore.dev>
In-Reply-To: <322262@nixpkgs.nixlore.dev>
References: <322262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322262/commits/38d4b288452cfde40edcba439f2ff1980b54ab33
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ii/iio-oscilloscope/package.nix | 60 ++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/ii/iio-oscilloscope/package.nix

diff --git a/pkgs/by-name/ii/iio-oscilloscope/package.nix b/pkgs/by-name/ii/iio-oscilloscope/package.nix
new file mode 100644
index 000000000000..d1dfaedd8158
--- /dev/null
+++ b/pkgs/by-name/ii/iio-oscilloscope/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  wrapGAppsHook3,
+  curl,
+  fftw,
+  gtk3,
+  gtkdatabox,
+  jansson,
+  libad9361,
+  libiio,
+  libxml2,
+  matio,
+  pcre2,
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
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    curl
+    fftw
+    gtk3
+    gtkdatabox
+    jansson
+    libad9361
+    libiio
+    libxml2
+    matio
+    pcre2
+  ];
+
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=maybe-uninitialized";
+  cmakeFlags = [ "-DCMAKE_POLKIT_PREFIX=${placeholder "out"}" ];
+
+  meta = with lib; {
+    description = "Analog Devices' oscilloscope software for Industrial IO (IIO) devices";
+    homepage = "https://wiki.analog.com/resources/tools-software/linux-software/iio_oscilloscope";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ wucke13 ];
+    platforms = platforms.linux;
+  };
+})
