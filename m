From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] LPCNet: drop
Date: Sat, 03 May 2025 13:03:36 +0000
Message-ID: <403914.patch.a392ea5feb60@nixpkgs.nixlore.dev>
In-Reply-To: <403914@nixpkgs.nixlore.dev>
References: <403914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403914/commits/a392ea5feb603d900294fda83c795bece18f3987
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refs: https://github.com/drowe67/LPCNet/commit/023e19278d1ea04ebfe6e5d45d4c219ce358cf64
Refs: https://github.com/drowe67/LPCNet/commit/5d75aae3c06e6af7e618577579e79a47c9d16cfa
---
 pkgs/by-name/lp/LPCNet/package.nix | 84 ------------------------------
 pkgs/top-level/aliases.nix         |  1 +
 2 files changed, 1 insertion(+), 84 deletions(-)
 delete mode 100644 pkgs/by-name/lp/LPCNet/package.nix

diff --git a/pkgs/by-name/lp/LPCNet/package.nix b/pkgs/by-name/lp/LPCNet/package.nix
deleted file mode 100644
index c7bf42a7d7e9..000000000000
--- a/pkgs/by-name/lp/LPCNet/package.nix
+++ /dev/null
@@ -1,84 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchurl,
-  cmake,
-  codec2,
-  # for tests
-  octave,
-  sox,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "LPCNet";
-  version = "0.5";
-
-  src = fetchFromGitHub {
-    owner = "drowe67";
-    repo = "LPCNet";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-tHZLKXmuM86A6OpfS3CRRjhFbqj1Q/w1w56msdgLHb0=";
-  };
-
-  passthru = {
-    # Prebuilt neural network model that is needed during the build - can be overwritten
-    nnmodel = fetchurl {
-      url = "http://rowetel.com/downloads/deep/lpcnet_191005_v1.0.tgz";
-      hash = "sha256-UJRAkkdR/dh/+qVoPuPd3ZN69cgzuRBMzOZdUWFJJsg=";
-    };
-  };
-
-  preConfigure = ''
-    mkdir build
-    cp \
-      ${finalAttrs.finalPackage.passthru.nnmodel} \
-      build/${finalAttrs.finalPackage.passthru.nnmodel.name}
-  '';
-
-  prePatch = ''
-    patchShebangs *.sh unittest/*.sh
-  '';
-
-  nativeBuildInputs = [
-    cmake
-  ];
-
-  buildInputs = [
-    codec2
-  ];
-
-  cmakeFlags = lib.optionals (stdenv.cc.isClang && stdenv.hostPlatform.isAarch64) [
-    # unsupported option '-mfpu=' for target 'x86_64-apple-darwin'
-    "-DNEON=OFF"
-  ];
-
-  nativeCheckInputs = [
-    octave
-    sox
-  ];
-
-  disabledTests = lib.optionals (stdenv.cc.isClang && stdenv.hostPlatform.isAarch64) [
-    # disable tests that require NEON
-    "SIMD_functions"
-  ];
-
-  doCheck = true;
-  checkPhase = ''
-    runHook preCheck
-
-    export LD_LIBRARY_PATH="$LD_LIBRARY_PATH''${LD_LIBRARY_PATH:+:}/build/source/build/src"
-
-    ctest -j 1 --output-on-failure -E '^${lib.concatStringsSep "|" finalAttrs.disabledTests}$'
-
-    runHook postCheck
-  '';
-
-  meta = {
-    description = "Experimental Neural Net speech coding for FreeDV";
-    homepage = "https://github.com/drowe67/LPCNet";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ doronbehar ];
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a134f3e95f00..a2d621546582 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1093,6 +1093,7 @@ mapAliases {
   loc = throw "'loc' has been removed due to lack of upstream maintenance. Consider 'tokei' as an alternative."; # Added 2025-01-25
   loco-cli = loco; # Added 2025-02-24
   loop = throw "'loop' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
+  LPCNet = throw "'LPCNet' has been abandoned upstream"; # Added 2025-05-03
   luna-icons = throw "luna-icons has been removed as it was removed upstream"; # Added 2024-10-29
   lucene = throw "lucene has been removed since it was both wildly out of date and was not even built properly for 4 years"; # Added 2025-04-10
   lv_img_conv = throw "'lv_img_conv' has been removed from nixpkgs as it is broken"; # Added 2024-06-18
