From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] qmk: add smoke test
Date: Sat, 09 Dec 2023 00:51:30 +0000
Message-ID: <273047.patch.93fe0bfdef03@nixpkgs.nixlore.dev>
In-Reply-To: <273047@nixpkgs.nixlore.dev>
References: <273047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273047/commits/93fe0bfdef031bec84aa6c766dc12e2b329f74a4
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/qmk/default.nix    |  3 ++
 pkgs/tools/misc/qmk/smoke-test.nix | 74 ++++++++++++++++++++++++++++++
 2 files changed, 77 insertions(+)
 create mode 100644 pkgs/tools/misc/qmk/smoke-test.nix

diff --git a/pkgs/tools/misc/qmk/default.nix b/pkgs/tools/misc/qmk/default.nix
index fa0177d86d8f..d62c4a3e4eb3 100644
--- a/pkgs/tools/misc/qmk/default.nix
+++ b/pkgs/tools/misc/qmk/default.nix
@@ -11,6 +11,7 @@
 , gnumake
 , teensy-loader-cli
 , makeSetupHook
+, callPackage
 }:
 
 let
@@ -64,6 +65,8 @@ python3.pkgs.buildPythonApplication rec {
   # no tests implemented
   doCheck = false;
 
+  passthru.tests.smoke-test = callPackage ./smoke-test.nix { };
+
   meta = with lib; {
     homepage = "https://github.com/qmk/qmk_cli";
     description = "A program to help users work with QMK Firmware";
diff --git a/pkgs/tools/misc/qmk/smoke-test.nix b/pkgs/tools/misc/qmk/smoke-test.nix
new file mode 100644
index 000000000000..e6499dfc29b0
--- /dev/null
+++ b/pkgs/tools/misc/qmk/smoke-test.nix
@@ -0,0 +1,74 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, qmk
+}:
+
+# Ensure toolchains are capable of compiling for QMK platforms
+# Use handwired/onekey/*:default as a proxy for each MCU platform supported by QMK
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "qmk-firmware-smoke-test";
+  version = "0.23.1";
+
+  src = fetchFromGitHub {
+    owner = "qmk";
+    repo = "qmk_firmware";
+    rev = finalAttrs.version;
+    hash = "sha256-qIC87D2YdI2TV5rDRc22a3M7sJMP+qs4QFMHhJXGs2M=";
+    fetchSubmodules = true;
+  };
+
+  postPatch = ''
+    patchShebangs .
+  '';
+
+  nativeBuildInputs = [ qmk ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    qmkKeyboards=$(find keyboards/handwired/onekey -name 'info.json' | sed 's|keyboards/\(.*\)/info.json|\1:default|')
+
+    # RISC-V cross with picolibc not currently supported in nixpkgs
+    qmkDisableKeyboards=( "handwired/onekey/sipeed_longan_nano:default" )
+
+    for del in ''${qmkDisableKeyboards[@]}
+    do
+      qmkKeyboards=("''${qmkKeyboards[@]/$del}")
+    done
+    echo "building qmk keyboards"
+    echo "$qmkKeyboards"
+
+    export MAKEFLAGS="SKIP_VERSION=1"
+    qmk mass-compile -j ''${NIX_BUILD_CORES:-0} $qmkKeyboards || touch .failed
+    # Generate the step summary markdown
+    ./util/ci/generate_failure_markdown.sh || true
+    # Exit with failure if the compilation stage failed
+    [ ! -f .failed ] || exit 1
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/qmk_firmware/firmware
+    find . \( \
+      -name '*.bin' \
+      -or -name '*.hex' \
+      -or -name '*.uf2' \
+      -or -name 'failed.*' \) \
+      -exec install -m444 {} $out/share/qmk_firmware/firmware/ \;
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Open-source keyboard firmware for Atmel AVR and Arm USB families";
+    homepage = "https://qmk.fm";
+    license = with licenses; [ gpl2Only gpl3Only bsd3 ];
+    platforms = platforms.unix;
+    inherit (qmk.meta) maintainers;
+  };
+})
