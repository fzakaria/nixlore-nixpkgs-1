From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] microcodeIntel: Move package file into by-name structure
Date: Sat, 07 Sep 2024 20:53:56 +0000
Message-ID: <340379.patch.4108dbb113bd@nixpkgs.nixlore.dev>
In-Reply-To: <340379@nixpkgs.nixlore.dev>
References: <340379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340379/commits/4108dbb113bddb3668ef9b57e28feca9b5d32809
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/mi/microcode-intel/package.nix | 47 +++++++++++++++++++++
 pkgs/os-specific/linux/microcode/intel.nix  | 47 ---------------------
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 47 insertions(+), 49 deletions(-)
 create mode 100644 pkgs/by-name/mi/microcode-intel/package.nix
 delete mode 100644 pkgs/os-specific/linux/microcode/intel.nix

diff --git a/pkgs/by-name/mi/microcode-intel/package.nix b/pkgs/by-name/mi/microcode-intel/package.nix
new file mode 100644
index 000000000000..0ba907bbf0de
--- /dev/null
+++ b/pkgs/by-name/mi/microcode-intel/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libarchive,
+  iucode-tool,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "microcode-intel";
+  version = "20240813";
+
+  src = fetchFromGitHub {
+    owner = "intel";
+    repo = "Intel-Linux-Processor-Microcode-Data-Files";
+    rev = "microcode-${version}";
+    hash = "sha256-O2UWa04MnU9ndzvWy8fruOTm85PexEd+i1McQNz6uFE=";
+  };
+
+  nativeBuildInputs = [
+    iucode-tool
+    libarchive
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out kernel/x86/microcode
+    iucode_tool -w kernel/x86/microcode/GenuineIntel.bin intel-ucode/
+    touch -d @$SOURCE_DATE_EPOCH kernel/x86/microcode/GenuineIntel.bin
+    echo kernel/x86/microcode/GenuineIntel.bin | bsdtar --uid 0 --gid 0 -cnf - -T - | bsdtar --null -cf - --format=newc @- > $out/intel-ucode.img
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://www.intel.com/";
+    changelog = "https://github.com/intel/Intel-Linux-Processor-Microcode-Data-Files/releases/tag/${src.rev}";
+    description = "Microcode for Intel processors";
+    license = licenses.unfreeRedistributableFirmware;
+    platforms = [
+      "i686-linux"
+      "x86_64-linux"
+    ];
+    maintainers = with maintainers; [ felixsinger ];
+  };
+}
diff --git a/pkgs/os-specific/linux/microcode/intel.nix b/pkgs/os-specific/linux/microcode/intel.nix
deleted file mode 100644
index 0ba907bbf0de..000000000000
--- a/pkgs/os-specific/linux/microcode/intel.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  libarchive,
-  iucode-tool,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "microcode-intel";
-  version = "20240813";
-
-  src = fetchFromGitHub {
-    owner = "intel";
-    repo = "Intel-Linux-Processor-Microcode-Data-Files";
-    rev = "microcode-${version}";
-    hash = "sha256-O2UWa04MnU9ndzvWy8fruOTm85PexEd+i1McQNz6uFE=";
-  };
-
-  nativeBuildInputs = [
-    iucode-tool
-    libarchive
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out kernel/x86/microcode
-    iucode_tool -w kernel/x86/microcode/GenuineIntel.bin intel-ucode/
-    touch -d @$SOURCE_DATE_EPOCH kernel/x86/microcode/GenuineIntel.bin
-    echo kernel/x86/microcode/GenuineIntel.bin | bsdtar --uid 0 --gid 0 -cnf - -T - | bsdtar --null -cf - --format=newc @- > $out/intel-ucode.img
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    homepage = "https://www.intel.com/";
-    changelog = "https://github.com/intel/Intel-Linux-Processor-Microcode-Data-Files/releases/tag/${src.rev}";
-    description = "Microcode for Intel processors";
-    license = licenses.unfreeRedistributableFirmware;
-    platforms = [
-      "i686-linux"
-      "x86_64-linux"
-    ];
-    maintainers = with maintainers; [ felixsinger ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9026a8771ae9..da62add58128 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25995,8 +25995,6 @@ with pkgs;
 
   mlxbf-bootimages = callPackage ../misc/mlxbf-bootimages { };
 
-  microcodeIntel = callPackage ../os-specific/linux/microcode/intel.nix { };
-
   iucode-tool = callPackage ../os-specific/linux/microcode/iucode-tool.nix { };
 
   inherit (callPackages ../os-specific/linux/apparmor { })
