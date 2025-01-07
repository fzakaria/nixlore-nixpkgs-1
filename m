From: "LucasFA" <23667494+LucasFA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qc71_slimbook_laptop: init at 0-unstable-2025-02-17
Date: Tue, 07 Jan 2025 16:33:21 +0000
Message-ID: <371848.patch.7c36a8f67be7@nixpkgs.nixlore.dev>
In-Reply-To: <371848@nixpkgs.nixlore.dev>
References: <371848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371848/commits/7c36a8f67be7cc68944740059983a2fb71809a1e
X-GitHub-Login: LucasFA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package fork of the qc71_laptop package for Slimbook
laptop compatibility

The difference between the packaging files is minimal:
source, name, version and expected meta.*
---
 .../manual/release-notes/rl-2511.section.md   |  2 +
 .../linux/qc71_slimbook_laptop/default.nix    | 45 +++++++++++++++++++
 pkgs/top-level/linux-kernels.nix              |  2 +
 3 files changed, 49 insertions(+)
 create mode 100644 pkgs/os-specific/linux/qc71_slimbook_laptop/default.nix

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index 4c44cc4e5b08..19ea145e7bfc 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -20,6 +20,8 @@
 - [LACT](https://github.com/ilya-zlobintsev/LACT), a GPU monitoring and configuration tool, can now be enabled through [services.lact.enable](#opt-services.lact.enable).
   Note that for LACT to work properly on AMD GPU systems, you need to enable [hardware.amdgpu.overdrive.enable](#opt-hardware.amdgpu.overdrive.enable).
 
+- [qc71_slimbook_laptop](https://github.com/Slimbook-Team/qc71_laptop), a kernel module for Slimbook laptops.
+
 - [Broadcast Box](https://github.com/Glimesh/broadcast-box), a WebRTC broadcast server. Available as [services.broadcast-box](options.html#opt-services.broadcast-box.enable).
 
 - [SuiteNumérique Docs](https://github.com/suitenumerique/docs), a collaborative note taking, wiki and documentation web platform and alternative to Notion or Outline. Available as [services.lasuite-docs](#opt-services.lasuite-docs.enable).
diff --git a/pkgs/os-specific/linux/qc71_slimbook_laptop/default.nix b/pkgs/os-specific/linux/qc71_slimbook_laptop/default.nix
new file mode 100644
index 000000000000..36eb90b1847d
--- /dev/null
+++ b/pkgs/os-specific/linux/qc71_slimbook_laptop/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  kernel,
+  kernelModuleMakeFlags,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "qc71_slimbook_laptop";
+  version = "0-unstable-2025-02-17";
+
+  src = fetchFromGitHub {
+    owner = "Slimbook-Team";
+    repo = "qc71_laptop";
+    rev = "f1475751a272a7cf78321f60390da6108b4b3904";
+    hash = "sha256-/D3/v0mKaExMlUnGGTtRDEXOlylMWYeylJih/gzqqGA=";
+  };
+
+  nativeBuildInputs = kernel.moduleBuildDependencies;
+
+  makeFlags = kernelModuleMakeFlags ++ [
+    "VERSION=${version}"
+    "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -D qc71_laptop.ko -t $out/lib/modules/${kernel.modDirVersion}/extra
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch=slimbook" ];
+  };
+
+  meta = with lib; {
+    description = "Linux driver for QC71 laptop, with Slimbook patches";
+    homepage = "https://github.com/Slimbook-Team/qc71_laptop/";
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [ lucasfa ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 20be82251746..e749fcae06af 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -709,6 +709,8 @@ in
 
         qc71_laptop = callPackage ../os-specific/linux/qc71_laptop { };
 
+        qc71_slimbook_laptop = callPackage ../os-specific/linux/qc71_slimbook_laptop { };
+
         hid-ite8291r3 = callPackage ../os-specific/linux/hid-ite8291r3 { };
 
         hid-t150 = callPackage ../os-specific/linux/hid-t150 { };
