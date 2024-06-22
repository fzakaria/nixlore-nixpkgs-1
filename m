From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] amdgpu: add kernelModule.patches option
Date: Sat, 22 Jun 2024 04:08:03 +0000
Message-ID: <321663.patch.9ca663df059d@nixpkgs.nixlore.dev>
In-Reply-To: <321663@nixpkgs.nixlore.dev>
References: <321663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321663/commits/9ca663df059dbd3ef1919ff862b3b02a9db6e6e7
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
