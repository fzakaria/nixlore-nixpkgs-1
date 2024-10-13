From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] librealsense: add udev rules
Date: Sun, 13 Oct 2024 00:15:38 +0000
Message-ID: <348173.patch.964bb6b56835@nixpkgs.nixlore.dev>
In-Reply-To: <348173@nixpkgs.nixlore.dev>
References: <348173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348173/commits/964bb6b5683502447b59dc19d4c8839c43d0b09c
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/librealsense/default.nix        | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/pkgs/development/libraries/librealsense/default.nix b/pkgs/development/libraries/librealsense/default.nix
index d29a853e994b..6c070627655c 100644
--- a/pkgs/development/libraries/librealsense/default.nix
+++ b/pkgs/development/libraries/librealsense/default.nix
@@ -1,7 +1,13 @@
 { stdenv
 , config
 , lib
+, makeWrapper
+, v4l-utils
+, coreutils
+, gnugrep
+, gawk
 , fetchFromGitHub
+, runtimeShell
 , cmake
 , libusb1
 , nlohmann_json
@@ -59,6 +65,7 @@ stdenv.mkDerivation rec {
     cmake
     ninja
     pkg-config
+    makeWrapper
   ] ++ lib.optionals cudaSupport [
     cudaPackages.cuda_nvcc
   ];
@@ -87,6 +94,32 @@ stdenv.mkDerivation rec {
     # based on scripts/setup_udev_rules.sh
     install -Dm644 -t $out/lib/udev/rules.d/ ../config/99-realsense-libusb.rules
     install -Dm644 -t $out/lib/udev/rules.d/ ../config/99-realsense-d4xx-mipi-dfu.rules
+
+    substituteInPlace $out/lib/udev/rules.d/99-realsense-libusb.rules \
+      --replace-fail "/bin/sh" "${runtimeShell}" \
+      --replace-fail "chmod" "${coreutils}/bin/chmod" \
+      --replace-fail "uname" "${coreutils}/bin/uname" \
+      --replace-fail "sleep" "${coreutils}/bin/sleep" \
+      --replace-fail "cut" "${coreutils}/bin/cut" \
+      --replace-fail "/usr/local/bin/usb-R200-in_udev" "$out/opt/librealsense/usb-R200-in_udev"
+    substituteInPlace $out/lib/udev/rules.d/99-realsense-d4xx-mipi-dfu.rules \
+      --replace-fail "/bin/bash" "${runtimeShell}" \
+      --replace-fail "rs-enum.sh" "$out/bin/rs-enum.sh" \
+      --replace-fail "rs_ipu6_d457_bind.sh" "$out/bin/rs_ipu6_d457_bind.sh"
+
+    # install udev-required binaries, we avoid putting some of them in PATH
+    install -Dm755 -t $out/opt/librealsense/ ../config/usb-R200-in_udev
+    install -Dm755 -t $out/opt/librealsense/ ../config/usb-R200-in
+    install -Dm755 -t $out/bin/ ../scripts/rs-enum.sh
+    install -Dm755 -t $out/bin/ ../scripts/rs_ipu6_d457_bind.sh
+
+    substituteInPlace $out/opt/librealsense/usb-R200-in_udev \
+      --replace-fail "/usr/local/bin/usb-R200-in" "$out/opt/librealsense/usb-R200-in"
+    wrapProgram "$out/bin/rs-enum.sh" \
+      --prefix PATH : ${lib.makeBinPath [ coreutils gnugrep gawk v4l-utils ]}
+    wrapProgram "$out/bin/rs_ipu6_d457_bind.sh" \
+      --prefix PATH : ${lib.makeBinPath [ coreutils gnugrep v4l-utils ]}
+    patchShebangs $out/opt/librealsense/
   '';
 
   meta = with lib; {
