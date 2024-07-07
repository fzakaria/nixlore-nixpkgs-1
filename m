From: "Mica Semrick" <mica@silentumbrella.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] art: init at 1.22.1
Date: Sun, 07 Jul 2024 03:08:27 +0000
Message-ID: <325162.patch.804de78a0a10@nixpkgs.nixlore.dev>
In-Reply-To: <325162@nixpkgs.nixlore.dev>
References: <325162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325162/commits/804de78a0a1046430afda950deb5d734f8d98f6e
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/art/package.nix | 84 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  4 ++
 2 files changed, 88 insertions(+)
 create mode 100644 pkgs/by-name/ar/art/package.nix

diff --git a/pkgs/by-name/ar/art/package.nix b/pkgs/by-name/ar/art/package.nix
new file mode 100644
index 000000000000..1f9b0f638249
--- /dev/null
+++ b/pkgs/by-name/ar/art/package.nix
@@ -0,0 +1,84 @@
+{ lib
+, stdenv
+, fetchFromBitbucket
+, cmake
+, pkg-config
+, wrapGAppsHook3
+, makeWrapper
+, pixman
+, libpthreadstubs
+, gtkmm3
+, libXau
+, libXdmcp
+, lcms2
+, libiptcdata
+, fftw
+, expat
+, pcre
+, libsigcxx
+, lensfun
+, librsvg
+, libcanberra-gtk3
+, exiv2
+, exiftool
+, mimalloc
+}:
+
+stdenv.mkDerivation rec {
+  pname = "art";
+  version = "1.22.1";
+
+  src = fetchFromBitbucket {
+    owner = "agriggio";
+    repo = "art";
+    rev = version;
+    hash = "sha256-f6SnTvMelJaPGNeGboI34RvWXcJatEi1G6vfAdDFy8A=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    pixman
+    libpthreadstubs
+    gtkmm3
+    libXau
+    libXdmcp
+    lcms2
+    libiptcdata
+    fftw
+    expat
+    pcre
+    libsigcxx
+    lensfun
+    librsvg
+    exiv2
+    exiftool
+    libcanberra-gtk3
+    mimalloc
+  ];
+
+  cmakeFlags = [
+    "-DPROC_TARGET_NUMBER=2"
+    "-DCACHE_NAME_SUFFIX=\"\""
+  ];
+
+  CMAKE_CXX_FLAGS = toString [
+    "-std=c++11"
+    "-Wno-deprecated-declarations"
+    "-Wno-unused-result"
+  ];
+  env.CXXFLAGS = "-include cstdint"; # needed at least with gcc13 on aarch64-linux
+
+  meta = {
+    description = "A raw converter based on RawTherapee";
+    homepage = "https://bitbucket.org/agriggio/art/";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ paperdigits ];
+    mainProgram = "art";
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e439820389df..507700e0c3ff 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36151,6 +36151,10 @@ with pkgs;
 
   arena = callPackage ../games/arena { };
 
+  art = callPackage ../by-name/ar/art/package.nix {
+    fftw = fftwSinglePrec;
+  };
+
   arx-libertatis = libsForQt5.callPackage ../games/arx-libertatis { };
 
   asc = callPackage ../games/asc {
