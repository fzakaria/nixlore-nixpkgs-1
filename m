From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/amdgpu: add kernelModule.patches option
Date: Tue, 24 Jun 2025 16:54:44 +0000
Message-ID: <419624.patch.1b9592a7404a@nixpkgs.nixlore.dev>
In-Reply-To: <419624@nixpkgs.nixlore.dev>
References: <419624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419624/commits/1b9592a7404ad070167bc2391bb4619f78fc354d
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Atemu <git@atemu.net>
---
 .../hardware/amdgpu-kernel-module.nix         | 42 +++++++++++++++++++
 nixos/modules/services/hardware/amdgpu.nix    | 37 ++++++++++++++++
 2 files changed, 79 insertions(+)
 create mode 100644 nixos/modules/services/hardware/amdgpu-kernel-module.nix

diff --git a/nixos/modules/services/hardware/amdgpu-kernel-module.nix b/nixos/modules/services/hardware/amdgpu-kernel-module.nix
new file mode 100644
index 000000000000..5f165d5e66d8
--- /dev/null
+++ b/nixos/modules/services/hardware/amdgpu-kernel-module.nix
@@ -0,0 +1,42 @@
+# TODO there should probably be a generic mechanism to patch any in-kernel module like this
+{
+  stdenv,
+  kernel, # The kernel to patch
+  patches ? [ ],
+}:
+
+stdenv.mkDerivation {
+  pname = "amdgpu-kernel-module-customised";
+  inherit (kernel)
+    src
+    version
+    postPatch
+    nativeBuildInputs
+    modDirVersion
+    ;
+  patches = kernel.patches or [ ] ++ patches;
+
+  modulePath = "drivers/gpu/drm/amd/amdgpu";
+
+  buildPhase = ''
+    BUILT_KERNEL=${kernel.dev}/lib/modules/$modDirVersion/build
+
+    cp $BUILT_KERNEL/Module.symvers $BUILT_KERNEL/.config ${kernel.dev}/vmlinux ./
+
+    make "-j$NIX_BUILD_CORES" modules_prepare
+    make "-j$NIX_BUILD_CORES" M=$modulePath modules
+  '';
+
+  installPhase = ''
+    make \
+      INSTALL_MOD_PATH="$out" \
+      XZ="xz -T$NIX_BUILD_CORES" \
+      M="$modulePath" \
+      modules_install
+  '';
+
+  meta = {
+    description = "AMDGPU kernel module";
+    inherit (kernel.meta) license;
+  };
+}
diff --git a/nixos/modules/services/hardware/amdgpu.nix b/nixos/modules/services/hardware/amdgpu.nix
index 1da97d3b7754..5daea18787e1 100644
--- a/nixos/modules/services/hardware/amdgpu.nix
+++ b/nixos/modules/services/hardware/amdgpu.nix
@@ -42,6 +42,36 @@ in
         This allows for an earlier modeset to apply the preferred resolution in
         the beginning of the initramfs phase rather than after it.
       '';
+
+      patches = lib.mkOption {
+        type = with lib.types; listOf path;
+        default = [ ];
+        description = ''
+          Patches to apply to the kernel for the `amdgpu` kernel module build.
+
+          This is intended for applying small patches concerning only the
+          `amdgpu` module's internals without needing to rebuild the entire
+          kernel.
+
+          The patches are applied to the entire kernel tree but only the
+          `amdgpu` module will actually be built and used. You should therefore
+          not touch anything outside of `drivers/gpu/drm/amd/amdgpu` using the
+          patches as those modifications will not be present in the actual
+          kernel you will be running which might cause undefined and likely
+          erroneous behaviour.
+          Use {option}`boot.kernelPatches` instead for such cases.
+
+          A reboot is required for the patched module to be loaded.
+        '';
+        example = lib.literalExpression ''
+          [
+            (pkgs.fetchpatch2 {
+              url = "https://lore.kernel.org/lkml/20240610-amdgpu-min-backlight-quirk-v1-1-8459895a5b2a@weissschuh.net/raw";
+              hash = "";
+            })
+          ]
+        '';
+      };
     };
 
     opencl.enable = lib.mkEnableOption ''OpenCL support using ROCM runtime library'';
@@ -70,6 +100,13 @@ in
 
     boot.initrd.kernelModules = lib.optionals cfg.kernelModule.inInitrd [ "amdgpu" ];
 
+    boot.extraModulePackages = lib.mkIf (cfg.kernelModule.patches != [ ]) [
+      (pkgs.callPackage ./amdgpu-kernel-module.nix {
+        inherit (config.boot.kernelPackages) kernel;
+        inherit (cfg.kernelModule) patches;
+      })
+    ];
+
     hardware.graphics = lib.mkIf cfg.opencl.enable {
       enable = lib.mkDefault true;
       extraPackages = [
