From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] xilinx-bootgen: move to pkgs/by-name
Date: Mon, 29 Jul 2024 15:58:22 +0000
Message-ID: <330886.patch.303bc9a08ea8@nixpkgs.nixlore.dev>
In-Reply-To: <330886@nixpkgs.nixlore.dev>
References: <330886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330886/commits/303bc9a08ea89d46772aef55aba61eea326b802f
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xi/xilinx-bootgen/package.nix | 43 ++++++++++++++++++++++
 pkgs/tools/misc/xilinx-bootgen/default.nix | 43 ----------------------
 pkgs/top-level/all-packages.nix            |  2 -
 3 files changed, 43 insertions(+), 45 deletions(-)
 create mode 100644 pkgs/by-name/xi/xilinx-bootgen/package.nix
 delete mode 100644 pkgs/tools/misc/xilinx-bootgen/default.nix

diff --git a/pkgs/by-name/xi/xilinx-bootgen/package.nix b/pkgs/by-name/xi/xilinx-bootgen/package.nix
new file mode 100644
index 000000000000..9190d87986a1
--- /dev/null
+++ b/pkgs/by-name/xi/xilinx-bootgen/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  openssl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xilinx-bootgen";
+  version = "xilinx_v2024.1";
+
+  src = fetchFromGitHub {
+    owner = "xilinx";
+    repo = "bootgen";
+    rev = finalAttrs.version;
+    hash = "sha256-/gNAqjwfaD2NWxs2536XGv8g2IyRcQRHzgLcnCr4a34=";
+  };
+
+  buildInputs = [ openssl ];
+
+  enableParallelBuilding = true;
+
+  installPhase = ''
+    install -Dm755 bootgen $out/bin/bootgen
+  '';
+
+  meta = {
+    description = "Generate Boot Images for Xilinx Zynq and ZU+ SoCs";
+    longDescription = ''
+      Bootgen for Xilinx Zynq and ZU+ SoCs, without code related to generating
+      obfuscated key and without code to support FPGA encryption and
+      authentication. These features are only available as part of Bootgen
+      shipped with Vivado tools.
+
+      For more details about Bootgen, please refer to Xilinx UG1283.
+    '';
+    homepage = "https://github.com/Xilinx/bootgen";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.flokli lib.maintainers.jmbaur ];
+    mainProgram = "bootgen";
+  };
+})
diff --git a/pkgs/tools/misc/xilinx-bootgen/default.nix b/pkgs/tools/misc/xilinx-bootgen/default.nix
deleted file mode 100644
index 9190d87986a1..000000000000
--- a/pkgs/tools/misc/xilinx-bootgen/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  openssl,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xilinx-bootgen";
-  version = "xilinx_v2024.1";
-
-  src = fetchFromGitHub {
-    owner = "xilinx";
-    repo = "bootgen";
-    rev = finalAttrs.version;
-    hash = "sha256-/gNAqjwfaD2NWxs2536XGv8g2IyRcQRHzgLcnCr4a34=";
-  };
-
-  buildInputs = [ openssl ];
-
-  enableParallelBuilding = true;
-
-  installPhase = ''
-    install -Dm755 bootgen $out/bin/bootgen
-  '';
-
-  meta = {
-    description = "Generate Boot Images for Xilinx Zynq and ZU+ SoCs";
-    longDescription = ''
-      Bootgen for Xilinx Zynq and ZU+ SoCs, without code related to generating
-      obfuscated key and without code to support FPGA encryption and
-      authentication. These features are only available as part of Bootgen
-      shipped with Vivado tools.
-
-      For more details about Bootgen, please refer to Xilinx UG1283.
-    '';
-    homepage = "https://github.com/Xilinx/bootgen";
-    license = lib.licenses.asl20;
-    platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.flokli lib.maintainers.jmbaur ];
-    mainProgram = "bootgen";
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1c85f63b569e..cf8dc1f428b9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27731,8 +27731,6 @@ with pkgs;
 
   xf86_video_nested = callPackage ../os-specific/linux/xf86-video-nested { };
 
-  xilinx-bootgen = callPackage ../tools/misc/xilinx-bootgen { };
-
   xorg_sys_opengl = callPackage ../os-specific/linux/opengl/xorg-sys { };
 
   zd1211fw = callPackage ../os-specific/linux/firmware/zd1211 { };
