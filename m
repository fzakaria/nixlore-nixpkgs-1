From: "Karolis Stasaitis" <contact@carlossless.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blackmagic: 1.8.2 -> 1.10.2
Date: Tue, 29 Oct 2024 12:53:04 +0000
Message-ID: <352103.patch.86907e0c6184@nixpkgs.nixlore.dev>
In-Reply-To: <352103@nixpkgs.nixlore.dev>
References: <352103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352103/commits/86907e0c6184ea607e29041f4b37213029587c57
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gc/gcc-arm-embedded-12-2-rel1/package.nix | 97 +++++++++++++++++++
 .../embedded/blackmagic/default.nix           | 50 ++++++----
 .../development/embedded/blackmagic/helper.sh |  5 +-
 3 files changed, 133 insertions(+), 19 deletions(-)
 create mode 100644 pkgs/by-name/gc/gcc-arm-embedded-12-2-rel1/package.nix

diff --git a/pkgs/by-name/gc/gcc-arm-embedded-12-2-rel1/package.nix b/pkgs/by-name/gc/gcc-arm-embedded-12-2-rel1/package.nix
new file mode 100644
index 000000000000..445ce1a4c6af
--- /dev/null
+++ b/pkgs/by-name/gc/gcc-arm-embedded-12-2-rel1/package.nix
@@ -0,0 +1,97 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  ncurses5,
+  python39,
+  libxcrypt-legacy,
+  runtimeShell,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gcc-arm-embedded";
+  version = "12.2.rel1";
+
+  platform =
+    {
+      aarch64-darwin = "darwin-arm64";
+      aarch64-linux = "aarch64";
+      x86_64-darwin = "darwin-x86_64";
+      x86_64-linux = "x86_64";
+    }
+    .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  src = fetchurl {
+    url = "https://developer.arm.com/-/media/Files/downloads/gnu/${version}/binrel/arm-gnu-toolchain-${version}-${platform}-arm-none-eabi.tar.xz";
+    sha256 =
+      {
+        aarch64-darwin = "0j12n631bmbfvnfbmv4q7cfhmh4l7ka3vcjcvyw0vjqb4msyia91";
+        aarch64-linux = "131ydgndff7dyhkivfchbk43lv3cv2p172knkqilx64aapvk5qvy";
+        x86_64-darwin = "00i9gd1ny00681pwinh6ng9x45xsyrnwc6hm2vr348z9gasyxh00";
+        x86_64-linux = "0rv8r5zh0a5621v0xygxi8f6932qgwinw2s9vnniasp9z7897gl4";
+      }
+      .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+  dontPatchELF = true;
+  dontStrip = true;
+
+  installPhase = ''
+    mkdir -p $out
+    cp -r * $out
+  '';
+
+  preFixup = ''
+    find $out -type f | while read f; do
+      patchelf "$f" > /dev/null 2>&1 || continue
+      patchelf --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) "$f" || true
+      patchelf --set-rpath ${
+        lib.makeLibraryPath [
+          "$out"
+          stdenv.cc.cc
+          ncurses5
+          python39
+          libxcrypt-legacy
+        ]
+      } "$f" || true
+    done
+  '';
+
+  postFixup = ''
+    mv $out/bin/arm-none-eabi-gdb $out/bin/arm-none-eabi-gdb-unwrapped
+    cat <<EOF > $out/bin/arm-none-eabi-gdb
+    #!${runtimeShell}
+    export PYTHONPATH=${python39}/lib/python3.9
+    export PYTHONHOME=${python39.interpreter}
+    exec $out/bin/arm-none-eabi-gdb-unwrapped "\$@"
+    EOF
+    chmod +x $out/bin/arm-none-eabi-gdb
+  '';
+
+  meta = {
+    description = "Pre-built GNU toolchain from ARM Cortex-M & Cortex-R processors";
+    homepage = "https://developer.arm.com/open-source/gnu-toolchain/gnu-rm";
+    license = with lib.licenses; [
+      bsd2
+      gpl2
+      gpl3
+      lgpl21
+      lgpl3
+      mit
+    ];
+    maintainers = with lib.maintainers; [
+      prusnak
+      prtzl
+      carlossless
+    ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+}
diff --git a/pkgs/development/embedded/blackmagic/default.nix b/pkgs/development/embedded/blackmagic/default.nix
index bb09ade35f2f..2f76f4a10d5f 100644
--- a/pkgs/development/embedded/blackmagic/default.nix
+++ b/pkgs/development/embedded/blackmagic/default.nix
@@ -1,31 +1,38 @@
-{ stdenv, lib
-, fetchFromGitHub
-, gcc-arm-embedded
-, pkg-config
-, python3
-, hidapi
-, libftdi1
-, libusb1
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  gnumake,
+  pkg-config,
+  python3,
+  hidapi,
+  libftdi1,
+  libusb1,
+  gcc-arm-embedded-12-2-rel1,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation rec {
   pname = "blackmagic";
-  version = "1.8.2";
+  version = "1.10.2";
   # `git describe --always`
   firmwareVersion = "v${version}";
 
   src = fetchFromGitHub {
-    owner = "blacksphere";
+    owner = "blackmagic-debug";
     repo = "blackmagic";
-    rev = firmwareVersion;
-    hash = "sha256-NGzoohmpVwGOncr9AvHYANMf/oEskjmTXYj/Kdx2RwM=";
+    rev = "refs/tags/${firmwareVersion}";
+    hash = "sha256-ZhcVGSES+RPSjS7Pdk1EGWF8MfIW19HmHbvYtzMECME=";
     fetchSubmodules = true;
   };
 
   nativeBuildInputs = [
-    gcc-arm-embedded
+    gnumake
     pkg-config
     python3
+    # only this or previous versions of gcc-arm-embedded builds 1.10.2 in a way that fits into rom for the native platform
+    # https://github.com/blackmagic-debug/blackmagic/issues/1978
+    gcc-arm-embedded-12-2-rel1
   ];
 
   buildInputs = [
@@ -39,7 +46,7 @@ stdenv.mkDerivation rec {
   postPatch = ''
     # Prevent calling out to `git' to generate a version number:
     substituteInPlace src/Makefile \
-      --replace '$(shell git describe --always --dirty)' '${firmwareVersion}'
+      --replace-fail '$(shell if [ -e "../.git" ]; then git describe --always --dirty --tags; fi)' '${firmwareVersion}'
 
     # Fix scripts that generate headers:
     for f in $(find scripts libopencm3/scripts -type f); do
@@ -57,7 +64,10 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  meta = with lib; {
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
     description = "In-application debugger for ARM Cortex microcontrollers";
     mainProgram = "blackmagic";
     longDescription = ''
@@ -72,8 +82,12 @@ stdenv.mkDerivation rec {
       executable in the bin directory.
     '';
     homepage = "https://github.com/blacksphere/blackmagic";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ pjones sorki ];
-    platforms = platforms.unix;
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      pjones
+      sorki
+      carlossless
+    ];
+    platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/development/embedded/blackmagic/helper.sh b/pkgs/development/embedded/blackmagic/helper.sh
index 77f84ef890d4..9ab05553d9c5 100755
--- a/pkgs/development/embedded/blackmagic/helper.sh
+++ b/pkgs/development/embedded/blackmagic/helper.sh
@@ -17,6 +17,10 @@ PRODUCTS="blackmagic.bin blackmagic.hex blackmagic_dfu.bin blackmagic_dfu.hex"
 
 ################################################################################
 make_platform() {
+  if [ "$1" = "common" ]; then
+    return;
+  fi
+
   echo "Building for hardware platform $1"
 
   make clean
@@ -32,7 +36,6 @@ make_platform() {
       install -m 0444 "$f" "$out/firmware/$1"
     fi
   done
-
 }
 
 ################################################################################
