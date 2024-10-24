From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python312Packages.pillow-simd: drop
Date: Thu, 24 Oct 2024 03:32:30 +0000
Message-ID: <350832.patch.1971cea54925@nixpkgs.nixlore.dev>
In-Reply-To: <350832@nixpkgs.nixlore.dev>
References: <350832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350832/commits/1971cea5492516371f36931c5b2793074d7815cc
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pillow is on 11.0, pillow-simd remains on 9.5.0.post2. We've seen various
CVEs since, and since pillow-simd is a leaf package we remove it now.
---
 .../python-modules/pillow-simd/default.nix    | 63 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  5 --
 3 files changed, 1 insertion(+), 68 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pillow-simd/default.nix

diff --git a/pkgs/development/python-modules/pillow-simd/default.nix b/pkgs/development/python-modules/pillow-simd/default.nix
deleted file mode 100644
index 2d3551d171e9..000000000000
--- a/pkgs/development/python-modules/pillow-simd/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildPythonPackage,
-  fetchFromGitHub,
-  isPyPy,
-  isPy3k,
-  olefile,
-  freetype,
-  libjpeg,
-  zlib,
-  libtiff,
-  libwebp,
-  libxcrypt,
-  tcl,
-  lcms2,
-  libxcb,
-  tk,
-  libX11,
-  openjpeg,
-  libimagequant,
-  pyroma,
-  numpy,
-  defusedxml,
-  pytestCheckHook,
-  setuptools,
-}@args:
-
-import ../pillow/generic.nix (
-  rec {
-    pname = "Pillow-SIMD";
-    # check for release version on https://pypi.org/project/Pillow-SIMD/#history
-    # does not match the latest pillow release version!
-    version = "9.0.0.post1";
-    format = "setuptools";
-
-    disabled = !isPy3k;
-
-    src = fetchFromGitHub {
-      owner = "uploadcare";
-      repo = "pillow-simd";
-      rev = "v${version}";
-      hash = "sha256-qTZYhgHjVMXqoYl3mG1xVrFaWrPidSY8HlyFQizV27Y=";
-    };
-
-    meta = with lib; {
-      broken =
-        (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) || stdenv.hostPlatform.isDarwin;
-      homepage = "https://python-pillow.github.io/pillow-perf/";
-      description = "Friendly PIL fork - SIMD version";
-      longDescription = ''
-        Pillow-SIMD is "following" Pillow. Pillow-SIMD versions are 100% compatible drop-in replacements for Pillow of the same version.
-
-        SIMD stands for "single instruction, multiple data" and its essence is in performing the same operation on multiple data points simultaneously by using multiple processing elements. Common CPU SIMD instruction sets are MMX, SSE-SSE4, AVX, AVX2, AVX512, NEON.
-
-        Currently, Pillow-SIMD can be compiled with SSE4 (default) or AVX2 support.
-      '';
-      license = licenses.hpnd;
-      maintainers = [ ];
-    };
-  }
-  // args
-)
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index b55e051e41a5..634992d9eaee 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -402,6 +402,7 @@ mapAliases ({
   pdfminer = pdfminer-six; # added 2022-05-25
   pdfx = throw "pdfx has been removed because the upstream repository was archived in 2023"; # Added 2024-10-04
   pep257 = pydocstyle; # added 2022-04-12
+  pillow-simd = throw "pillow-simd has been removed for lagging behind pillow upstream, which exposes it to various security issues."; # Added 2024-10-24
   pixelmatch = "pixelmatch has been removed as it was unmaintained"; # Added 2024-08-18
   pkutils = throw "pkutils was removed as it was unused and is not applicable to modern Python build tools"; # added 2024-07-28
   poetry = throw "poetry was promoted to a top-level attribute, use poetry-core to build Python packages"; # added 2023-01-09
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bc41e8b2046f..492c9dba514d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10079,11 +10079,6 @@ self: super: with self; {
 
   pillow-jpls = callPackage ../development/python-modules/pillow-jpls { };
 
-  pillow-simd = callPackage ../development/python-modules/pillow-simd {
-      inherit (pkgs) freetype libjpeg zlib libtiff libwebp tcl lcms2 tk;
-      inherit (pkgs.xorg) libX11;
-  };
-
   pims = callPackage ../development/python-modules/pims { };
 
   pinboard = callPackage ../development/python-modules/pinboard { };
