From: "daspk04" <dpratyush.k@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] otb: init at 9.0.0
Date: Sat, 01 Mar 2025 09:50:30 +0000
Message-ID: <386032.patch.668987aee90e@nixpkgs.nixlore.dev>
In-Reply-To: <386032@nixpkgs.nixlore.dev>
References: <386032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386032/commits/668987aee90e56958f17ee87d59ac669ed1919b2
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ot/otb/package.nix | 108 ++++++++++++++++++++++++++++++++
 1 file changed, 108 insertions(+)
 create mode 100644 pkgs/by-name/ot/otb/package.nix

diff --git a/pkgs/by-name/ot/otb/package.nix b/pkgs/by-name/ot/otb/package.nix
new file mode 100644
index 000000000000..8e5e4dbd76aa
--- /dev/null
+++ b/pkgs/by-name/ot/otb/package.nix
@@ -0,0 +1,108 @@
+{
+  cmake,
+  callPackage,
+  fetchFromGitHub,
+  makeWrapper,
+  lib,
+  stdenv,
+  swig,
+  which,
+  boost,
+  curl,
+  gdal,
+  libsvm,
+  libgeotiff,
+  muparser,
+  muparserx,
+  opencv,
+  perl,
+  python3,
+  shark,
+  tinyxml,
+  enableFeatureExtraction ? true,
+  enableHyperspectral ? true,
+  enableLearning ? true,
+  enableMiscellaneous ? true,
+  enableOpenMP ? false,
+  enablePython ? true,
+  extraPythonPackages ? ps: with ps; [ ],
+  enableRemote ? true,
+  enableSAR ? true,
+  enableSegmentation ? true,
+  enableStereoProcessing ? true,
+}:
+let
+  inherit (lib) optionalString optionals optional;
+  pythonInputs =
+    optionals enablePython (with python3.pkgs; [ numpy ]) ++ (extraPythonPackages python3.pkgs);
+
+  otb-itk = callPackage ./itk_4_13/package.nix { };
+  otb-shark = shark.override { enableOpenMP = enableOpenMP; };
+
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "otb";
+  version = "9.0.0";
+
+  src = fetchFromGitHub {
+    owner = "orfeotoolbox";
+    repo = "otb";
+    tag = finalAttrs.version;
+    hash = "sha256-Ut2aimQL6Reg62iceoaM7/nRuEV8PBWtOK7KFHKp0ws=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    makeWrapper
+    swig
+    which
+  ];
+
+  # https://www.orfeo-toolbox.org/CookBook/CompilingOTBFromSource.html#native-build-with-system-dependencies
+  # activates all modules and python by default
+  cmakeFlags =
+    optional enableFeatureExtraction (lib.cmakeBool "OTB_BUILD_FeaturesExtraction" true)
+    ++ optional enableHyperspectral (lib.cmakeBool "OTB_BUILD_Hyperspectral" true)
+    ++ optional enableLearning (lib.cmakeBool "OTB_BUILD_Learning" true)
+    ++ optional enableMiscellaneous (lib.cmakeBool "OTB_BUILD_Miscellaneous" true)
+    ++ optional enableOpenMP (lib.cmakeBool "OTB_USE_OPENMP" true)
+    ++ optional enableRemote (lib.cmakeBool "OTB_BUILD_RemoteModules" true)
+    ++ optional enableSAR (lib.cmakeBool "OTB_BUILD_SAR" true)
+    ++ optional enableSegmentation (lib.cmakeBool "OTB_BUILD_Segmentation" true)
+    ++ optional enableStereoProcessing (lib.cmakeBool "OTB_BUILD_StereoProcessing" true)
+    ++ optional enablePython (lib.cmakeBool "OTB_WRAP_PYTHON" true)
+    ++ optional finalAttrs.doInstallCheck (lib.cmakeBool "BUILD_TESTING" true);
+
+  propagatedBuildInputs = [
+    boost
+    curl
+    gdal
+    libgeotiff
+    libsvm
+    muparser
+    muparserx
+    opencv
+    otb-itk
+    otb-shark
+    perl
+    swig
+    tinyxml
+  ] ++ optionals enablePython ([ python3 ] ++ pythonInputs);
+
+  doInstallCheck = true;
+
+  pythonPath = optionals enablePython pythonInputs;
+
+  postInstall = ''
+    wrapProgram $out/bin/otbcli \
+    --set OTB_INSTALL_DIR "$out" \
+    --set OTB_APPLICATION_PATH "$out/lib/otb/applications"
+  '';
+
+  meta = {
+    description = "Open Source processing of remote sensing images";
+    homepage = "https://www.orfeo-toolbox.org/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ daspk04 ];
+  };
+})
