From: "Moritz Sanft" <58110325+msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] systemd: compile with BTF information
Date: Wed, 07 May 2025 07:42:10 +0000
Message-ID: <404864.patch.3fa95e4e9af4@nixpkgs.nixlore.dev>
In-Reply-To: <404864@nixpkgs.nixlore.dev>
References: <404864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404864/commits/3fa95e4e9af45476ac10ae7ab380d78aab031d03
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds the necessary BTF information for systemd's BPF programs. This relies on a purpose-built, minimal kernel, from which the `vmlinux.h` header file with the kernel-internal definitions is generated. Note that the systemd derivation is not depending on that specific kernel, it's just used for initial compilation. At runtime, the symbols are relocated using BPF CO-RE.
---
 pkgs/os-specific/linux/systemd/default.nix    | 10 ++++
 .../os-specific/linux/systemd/vmlinux-btf.nix | 60 +++++++++++++++++++
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/os-specific/linux/systemd/vmlinux-btf.nix

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index a04930180b89..5d60e6ca7b92 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -18,6 +18,7 @@
   glibcLocales,
   autoPatchelfHook,
   fetchpatch,
+  callPackage,
 
   # glib is only used during tests (test-bus-gvariant, test-bus-marshal)
   glib,
@@ -87,6 +88,10 @@
   bpftools,
   libbpf,
 
+  # vmlinux.h file containing the kernel's BTF information,
+  # used throughout systemd's BPF programs.
+  vmlinux-btf ? callPackage ./vmlinux-btf.nix { },
+
   # Needed to produce a ukify that works for cross compiling UKIs.
   targetPackages,
 
@@ -615,6 +620,10 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonBool "b_pie" true)
 
   ]
+  ++ lib.optionals withLibBPF [
+    (lib.mesonOption "vmlinux-h" "provided")
+    (lib.mesonOption "vmlinux-h-path" "${vmlinux-btf}/vmlinux.h")
+  ]
   ++ lib.optionals (withShellCompletions == false) [
     (lib.mesonOption "bashcompletiondir" "no")
     (lib.mesonOption "zshcompletiondir" "no")
@@ -936,6 +945,7 @@ stdenv.mkDerivation (finalAttrs: {
       withUtmp
       util-linux
       kmod
+      vmlinux-btf
       ;
 
     kbd = kbd';
diff --git a/pkgs/os-specific/linux/systemd/vmlinux-btf.nix b/pkgs/os-specific/linux/systemd/vmlinux-btf.nix
new file mode 100644
index 000000000000..4f5c2fdfe56e
--- /dev/null
+++ b/pkgs/os-specific/linux/systemd/vmlinux-btf.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  linuxManualConfig,
+  linuxConfig,
+  mergeKernelConfigs,
+  linuxHeaders,
+  bpftools,
+  runCommand,
+  writeText,
+}:
+let
+  # Create a minimal kernel config file, which is sufficient for the BTF
+  # that systemd uses.
+  configfile =
+    let
+      baseConfig = linuxConfig {
+        inherit (linuxHeaders) src;
+        makeTarget = "allnoconfig";
+      };
+      extraConfig = writeText "systemd-btf.config" ''
+        CONFIG_BPF=y
+        CONFIG_BPF_SYSCALL=y
+        CONFIG_BPF_JIT=y
+        CONFIG_BPF_JIT_ALWAYS_ON=y
+        CONFIG_BPF_JIT_DEFAULT_ON=y
+        CONFIG_CGROUPS=y
+        CONFIG_CGROUP_BPF=y
+        CONFIG_DEBUG_KERNEL=y
+        CONFIG_DEBUG_INFO=y
+        CONFIG_DEBUG_INFO_DWARF_TOOLCHAIN_DEFAULT=y
+        CONFIG_DEBUG_INFO_BTF=y
+      '';
+    in
+    mergeKernelConfigs {
+      configs = [
+        baseConfig
+        extraConfig
+      ];
+      inherit (linuxHeaders) src;
+    };
+
+  # The actual kernel ELF.
+  vmlinux = linuxManualConfig {
+    inherit (linuxHeaders) version src;
+    inherit configfile;
+  };
+in
+runCommand "systemd-btf"
+  {
+    inherit (linuxHeaders) version;
+    nativeBuildInputs = [
+      bpftools
+    ];
+    meta.description = "BTF for systemd";
+    passthru.kernel = vmlinux;
+  }
+  ''
+    mkdir -p $out
+    bpftool btf dump file ${vmlinux.dev}/vmlinux format c > $out/vmlinux.h
+  ''
