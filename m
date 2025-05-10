From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/59] python3Packages.imagecodecs: init at 2025.3.30
Date: Sat, 10 May 2025 08:36:53 +0000
Message-ID: <405825.patch.c1d3a123a444@nixpkgs.nixlore.dev>
In-Reply-To: <405825@nixpkgs.nixlore.dev>
References: <405825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405825/commits/c1d3a123a4440b2e365eea94aa01c6acfdd88953
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/imagecodecs/default.nix    | 90 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 92 insertions(+)
 create mode 100644 pkgs/development/python-modules/imagecodecs/default.nix

diff --git a/pkgs/development/python-modules/imagecodecs/default.nix b/pkgs/development/python-modules/imagecodecs/default.nix
new file mode 100644
index 000000000000..30dfe4dc7de7
--- /dev/null
+++ b/pkgs/development/python-modules/imagecodecs/default.nix
@@ -0,0 +1,90 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  cython,
+  numpy,
+  setuptools,
+  pkgs,
+  jxrlib,
+  lcms2,
+  lerc,
+  libdeflate,
+  libpng,
+  libtiff,
+  libwebp,
+  openjpeg,
+  xz,
+  zlib,
+  zstd,
+  pytest,
+}:
+
+let
+  version = "2025.3.30";
+in
+buildPythonPackage {
+  pname = "imagecodecs";
+  inherit version;
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "cgohlke";
+    repo = "imagecodecs";
+    tag = "v${version}";
+    hash = "sha256-KtrQNABQOr3mNiWOfaZBcFceSCixPGV8Hte2uPKn1+k=";
+  };
+
+  build-system = [
+    cython
+    numpy
+    setuptools
+  ];
+
+  nativeBuildInputs = [
+    pkgs.lz4.dev # lz4 was hidden by python3Packages.lz4
+    lcms2.dev
+    openjpeg.dev
+  ];
+
+  buildInputs = [
+    pkgs.lz4
+    jxrlib
+    lcms2
+    lerc
+    libdeflate
+    libpng
+    libtiff
+    libwebp
+    openjpeg
+    xz # liblzma
+    zlib
+    zstd
+  ];
+
+  dependencies = [
+    numpy
+  ];
+
+  prePatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "/usr/include/openjpeg" "${openjpeg.dev}/include/openjpeg" \
+      --replace-fail "/usr/include/jxrlib" "${jxrlib}/include/jxrlib"
+  '';
+
+  nativeCheckInputs = [
+    pytest
+  ];
+
+  pythonImportsCheck = [
+    "imagecodecs"
+  ];
+
+  meta = {
+    description = "Image transformation, compression, and decompression codecs";
+    homepage = "https://github.com/cgohlke/imagecodecs";
+    changelog = "https://github.com/cgohlke/imagecodecs/blob/v${version}/CHANGES.rst";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ yzx9 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index da56c50d4fac..f2d7e44aa04f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6572,6 +6572,8 @@ self: super: with self; {
 
   image-go-nord = callPackage ../development/python-modules/image-go-nord { };
 
+  imagecodecs = callPackage ../development/python-modules/imagecodecs { };
+
   imagecodecs-lite = callPackage ../development/python-modules/imagecodecs-lite { };
 
   imagecorruptions = callPackage ../development/python-modules/imagecorruptions { };
