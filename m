From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] microcodeAmd: Move package file into by-name structure
Date: Sat, 07 Sep 2024 20:53:55 +0000
Message-ID: <340379.patch.e9184559d187@nixpkgs.nixlore.dev>
In-Reply-To: <340379@nixpkgs.nixlore.dev>
References: <340379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340379/commits/e9184559d1876f0a7668d13eadea664a26f84bf8
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/mi/microcode-amd/package.nix | 39 +++++++++++++++++++++++
 pkgs/os-specific/linux/microcode/amd.nix  | 39 -----------------------
 pkgs/top-level/all-packages.nix           |  2 --
 3 files changed, 39 insertions(+), 41 deletions(-)
 create mode 100644 pkgs/by-name/mi/microcode-amd/package.nix
 delete mode 100644 pkgs/os-specific/linux/microcode/amd.nix

diff --git a/pkgs/by-name/mi/microcode-amd/package.nix b/pkgs/by-name/mi/microcode-amd/package.nix
new file mode 100644
index 000000000000..44399fdb7ca8
--- /dev/null
+++ b/pkgs/by-name/mi/microcode-amd/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  linux-firmware,
+  libarchive,
+}:
+
+stdenv.mkDerivation {
+  pname = "amd-ucode";
+  version = linux-firmware.version;
+
+  src = linux-firmware;
+
+  sourceRoot = ".";
+
+  nativeBuildInputs = [ libarchive ];
+
+  buildPhase = ''
+    mkdir -p kernel/x86/microcode
+    find ${linux-firmware}/lib/firmware/amd-ucode -name \*.bin -print0 | sort -z |\
+      xargs -0 -I{} sh -c 'cat {} >> kernel/x86/microcode/AuthenticAMD.bin'
+  '';
+
+  installPhase = ''
+    mkdir -p $out
+    touch -d @$SOURCE_DATE_EPOCH kernel/x86/microcode/AuthenticAMD.bin
+    echo kernel/x86/microcode/AuthenticAMD.bin | bsdtar --uid 0 --gid 0 -cnf - -T - | bsdtar --null -cf - --format=newc @- > $out/amd-ucode.img
+  '';
+
+  meta = with lib; {
+    description = "AMD Processor microcode patch";
+    homepage = "https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git";
+    license = licenses.unfreeRedistributableFirmware;
+    platforms = [
+      "i686-linux"
+      "x86_64-linux"
+    ];
+  };
+}
diff --git a/pkgs/os-specific/linux/microcode/amd.nix b/pkgs/os-specific/linux/microcode/amd.nix
deleted file mode 100644
index 44399fdb7ca8..000000000000
--- a/pkgs/os-specific/linux/microcode/amd.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  stdenv,
-  linux-firmware,
-  libarchive,
-}:
-
-stdenv.mkDerivation {
-  pname = "amd-ucode";
-  version = linux-firmware.version;
-
-  src = linux-firmware;
-
-  sourceRoot = ".";
-
-  nativeBuildInputs = [ libarchive ];
-
-  buildPhase = ''
-    mkdir -p kernel/x86/microcode
-    find ${linux-firmware}/lib/firmware/amd-ucode -name \*.bin -print0 | sort -z |\
-      xargs -0 -I{} sh -c 'cat {} >> kernel/x86/microcode/AuthenticAMD.bin'
-  '';
-
-  installPhase = ''
-    mkdir -p $out
-    touch -d @$SOURCE_DATE_EPOCH kernel/x86/microcode/AuthenticAMD.bin
-    echo kernel/x86/microcode/AuthenticAMD.bin | bsdtar --uid 0 --gid 0 -cnf - -T - | bsdtar --null -cf - --format=newc @- > $out/amd-ucode.img
-  '';
-
-  meta = with lib; {
-    description = "AMD Processor microcode patch";
-    homepage = "https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git";
-    license = licenses.unfreeRedistributableFirmware;
-    platforms = [
-      "i686-linux"
-      "x86_64-linux"
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e840bf055948..9026a8771ae9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25995,8 +25995,6 @@ with pkgs;
 
   mlxbf-bootimages = callPackage ../misc/mlxbf-bootimages { };
 
-  microcodeAmd = callPackage ../os-specific/linux/microcode/amd.nix { };
-
   microcodeIntel = callPackage ../os-specific/linux/microcode/intel.nix { };
 
   iucode-tool = callPackage ../os-specific/linux/microcode/iucode-tool.nix { };
