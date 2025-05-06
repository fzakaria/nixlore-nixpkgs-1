From: "Moritz Sanft" <58110325+msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] systemd: compile with BTF information
Date: Tue, 06 May 2025 18:56:22 +0000
Message-ID: <404715.patch.c5a458434f10@nixpkgs.nixlore.dev>
In-Reply-To: <404715@nixpkgs.nixlore.dev>
References: <404715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404715/commits/c5a458434f10fa8af1a0188e850e476ca9f1e66f
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds the necessary BTF information for systemd's BPF programs. This relies on a purpose-built, minimal kernel, from which the `vmlinux.h` header file with the kernel-internal definitions is generated. Note that the systemd derivation is not depending on that specific kernel, it's just used for initial compilation. At runtime, the symbols are relocated using BPF CO-RE.
---
 pkgs/os-specific/linux/systemd/default.nix    | 16 +++-
 .../os-specific/linux/systemd/vmlinux-btf.nix | 78 +++++++++++++++++++
 2 files changed, 92 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/os-specific/linux/systemd/vmlinux-btf.nix

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index ea06f5281950..a022426b9f9c 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -18,6 +18,7 @@
   glibcLocales,
   autoPatchelfHook,
   fetchpatch,
+  callPackage,
 
   # glib is only used during tests (test-bus-gvariant, test-bus-marshal)
   glib,
@@ -87,6 +88,12 @@
   bpftools,
   libbpf,
 
+  # vmlinux.h file containing the kernel's BTF information,
+  # used throughout systemd's BPF programs.
+  # When building systemd for a customized kernel, you'll want
+  # to set this to the path of the vmlinux.h file of your kernel.
+  vmlinux-h ? "${callPackage ./vmlinux-btf.nix { }}/vmlinux.h",
+
   # Needed to produce a ukify that works for cross compiling UKIs.
   targetPackages,
 
@@ -541,6 +548,11 @@ stdenv.mkDerivation (finalAttrs: {
       (lib.mesonEnable "remote" withRemote)
       (lib.mesonEnable "microhttpd" withRemote)
 
+      # BPF
+      (lib.mesonEnable "bpf-framework" withLibBPF)
+      (lib.mesonOption "vmlinux-h" "provided")
+      (lib.mesonOption "vmlinux-h-path" vmlinux-h)
+
       (lib.mesonEnable "pam" withPam)
       (lib.mesonEnable "acl" withAcl)
       (lib.mesonEnable "audit" withAudit)
@@ -560,7 +572,6 @@ stdenv.mkDerivation (finalAttrs: {
       (lib.mesonEnable "selinux" withSelinux)
       (lib.mesonEnable "tpm2" withTpm2Tss)
       (lib.mesonEnable "pcre2" withPCRE2)
-      (lib.mesonEnable "bpf-framework" withLibBPF)
       (lib.mesonEnable "bootloader" withBootloader)
       (lib.mesonEnable "ukify" withUkify)
       (lib.mesonEnable "kmod" withKmod)
@@ -598,7 +609,6 @@ stdenv.mkDerivation (finalAttrs: {
       (lib.mesonBool "create-log-dirs" false)
       (lib.mesonBool "smack" true)
       (lib.mesonBool "b_pie" true)
-
     ]
     ++ lib.optionals (withShellCompletions == false) [
       (lib.mesonOption "bashcompletiondir" "no")
@@ -608,6 +618,7 @@ stdenv.mkDerivation (finalAttrs: {
       (lib.mesonBool "gshadow" false)
       (lib.mesonBool "idn" false)
     ];
+
   preConfigure =
     let
       # A list of all the runtime binaries referenced by the source code (plus
@@ -894,6 +905,7 @@ stdenv.mkDerivation (finalAttrs: {
       util-linux
       kmod
       kbd
+      vmlinux-h
       ;
 
     # Many TPM2-related units are only installed if this trio of features are
diff --git a/pkgs/os-specific/linux/systemd/vmlinux-btf.nix b/pkgs/os-specific/linux/systemd/vmlinux-btf.nix
new file mode 100644
index 000000000000..8f43f14d6f75
--- /dev/null
+++ b/pkgs/os-specific/linux/systemd/vmlinux-btf.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  linuxManualConfig,
+  stdenv,
+  linuxHeaders,
+  bison,
+  flex,
+  pahole,
+  bpftools,
+}:
+let
+  # Create a minimal kernel config file, which is sufficient for the BTF
+  # that systemd uses.
+  configfile = stdenv.mkDerivation {
+    name = "systemd-btf-config";
+    inherit (linuxHeaders) version src;
+
+    nativeBuildInputs = [
+      bison
+      flex
+      pahole
+    ];
+
+    postPatch = ''
+      patchShebangs scripts/
+    '';
+
+    buildPhase = ''
+      make allnoconfig
+
+      cat <<EOF >.config-fragment
+      CONFIG_BPF=y
+      CONFIG_BPF_SYSCALL=y
+      CONFIG_BPF_JIT=y
+      CONFIG_BPF_JIT_ALWAYS_ON=y
+      CONFIG_BPF_JIT_DEFAULT_ON=y
+      CONFIG_CGROUPS=y
+      CONFIG_CGROUP_BPF=y
+      CONFIG_DEBUG_KERNEL=y
+      CONFIG_DEBUG_INFO=y
+      CONFIG_DEBUG_INFO_DWARF_TOOLCHAIN_DEFAULT=y
+      CONFIG_DEBUG_INFO_BTF=y
+      EOF
+
+      ./scripts/kconfig/merge_config.sh .config .config-fragment
+    '';
+
+    installPhase = ''
+      cp .config $out
+    '';
+  };
+
+  # The actual kernel ELF.
+  vmlinux =
+    (linuxManualConfig {
+      inherit (linuxHeaders) version src;
+      inherit configfile;
+      modDirVersion = lib.versions.pad 3 linuxHeaders.version;
+      allowImportFromDerivation = false;
+    }).vmlinux;
+in
+stdenv.mkDerivation {
+  name = "systemd-btf";
+  version = linuxHeaders.version;
+
+  dontUnpack = true;
+
+  nativeBuildInputs = [
+    bpftools
+  ];
+
+  buildPhase = ''
+    mkdir -p $out
+    bpftool btf dump file ${vmlinux}/vmlinux format c > $out/vmlinux.h
+  '';
+
+  meta.description = "BTF for systemd";
+}
