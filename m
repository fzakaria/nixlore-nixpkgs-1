From: "J" <j@openmesh.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] Add netboot capability (including iPXE support)
Date: Mon, 05 Aug 2024 04:06:36 +0000
Message-ID: <332392.patch.a25e46d10eba@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/a25e46d10ebabd74bbb2b5f1c2dac2d6612da992
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/xnodeos-build-netboot.yml | 36 +++++++++++++++++
 Makefile                                    | 13 +++---
 README.md                                   | 11 +++++-
 flake.nix                                   |  1 +
 packages/image/format/netboot.nix           | 33 ++++++++++++++++
 packages/netboot.nix                        | 44 +++++++++++++++++++++
 6 files changed, 130 insertions(+), 8 deletions(-)
 create mode 100644 .github/workflows/xnodeos-build-netboot.yml
 create mode 100644 packages/image/format/netboot.nix
 create mode 100644 packages/netboot.nix

diff --git a/.github/workflows/xnodeos-build-netboot.yml b/.github/workflows/xnodeos-build-netboot.yml
new file mode 100644
index 000000000000..d10440cbca22
--- /dev/null
+++ b/.github/workflows/xnodeos-build-netboot.yml
@@ -0,0 +1,36 @@
+---
+
+on:
+  push:
+    branches:
+      - main
+      - dev
+
+jobs:
+  build:
+    name: Build XnodeOS ISO Image
+    runs-on: ubuntu-22.04
+    steps:
+      - name: Git checkout
+        uses: actions/checkout@v3
+      - name: Install Nix
+        uses: cachix/install-nix-action@v22
+        with:
+          nix_path: nixpkgs=channel:nixos-unstable
+      - name: Build XnodeOS Netboot Image
+        run: make netboot
+      - name: Archive iPXE Chainload Script as Build Artifact
+        uses: actions/upload-artifact@v4
+        with:
+          name: ipxe
+          path: result/ipxe
+      - name: Archive XnodeOS Linux Kernel Image as Build Artifact
+        uses: actions/upload-artifact@v4
+        with:
+          name: kernel
+          path: result/kernel
+      - name: Archive XnodeOS Initial Ramdisk Image as Build Artifact
+        uses: actions/upload-artifact@v4
+        with:
+          name: initrd
+          path: result/initrd
diff --git a/Makefile b/Makefile
index fe568e014eb4..0187d6da93e7 100644
--- a/Makefile
+++ b/Makefile
@@ -1,12 +1,13 @@
-.PHONY: clean iso all
+.PHONY: clean iso ipxe install all default
+
+default:
+	echo 'you must choose one of: clean, iso, or netboot'
 
 clean:
 	rm -rf result
 
 iso:
-	nix --extra-experimental-features nix-command --extra-experimental-features flakes build '.#iso'
-
-install:
-	sudo cp result/iso/nixos.iso ~/Downloads/nixos.iso
+	nix build --extra-experimental-features nix-command --extra-experimental-features flakes -L --print-out-paths '.#iso'
 
-all: clean iso
+netboot:
+	nix build --extra-experimental-features nix-command --extra-experimental-features flakes -L --print-out-paths '.#netboot'
diff --git a/README.md b/README.md
index ff8b4b7543b5..04f86c5ccb61 100644
--- a/README.md
+++ b/README.md
@@ -1,13 +1,20 @@
 # XnodeOS
-XnodeOS is a modularised configurable operating-system for servers built on NixOS, you can find all of our nix flakes and modules here.
+XnodeOS is a modularised opinionated-yet-configurable operating system for Xnodes based on NixOS.
 
 ## building
 1. `make clean`
-2. `make iso`
+2. `make iso` or `make netboot`
 
 ## requirements
 You must have the nix package installed for this build to work.
 
+## testing netboot
+```
+$ make clean netboot
+$ cd result
+$ python3 -m http.server&
+$ qemu-system-x86_64 -enable-kvm -m 2G -cpu 2 -serial mon:stdio -net user,bootfile="http://localhost:8000/ipxe" -net nic -msg timestamp=on
+```
 
 ### FEATURE: SSH-Keys
 In the local environment where you are running make iso you need to pass the key in by one of the following methods:
diff --git a/flake.nix b/flake.nix
index cf09f6339976..3043c7d83300 100644
--- a/flake.nix
+++ b/flake.nix
@@ -14,6 +14,7 @@
       packages = {
         x86_64-linux = {
           iso = import ./packages/iso.nix flakeContext;
+          netboot = import ./packages/netboot.nix flakeContext;
         };
       };
     };
diff --git a/packages/image/format/netboot.nix b/packages/image/format/netboot.nix
new file mode 100644
index 000000000000..a68a426648e2
--- /dev/null
+++ b/packages/image/format/netboot.nix
@@ -0,0 +1,33 @@
+{modulesPath, pkgs, config, ... }: {
+
+  imports = [
+    "${toString modulesPath}/installer/netboot/netboot-minimal.nix"
+  ];
+
+  system.build = rec {
+    image = pkgs.runCommand "image" { buildInputs = [ pkgs.nukeReferences ]; } ''
+      mkdir $out
+      cp ${config.system.build.kernel}/${config.system.boot.loader.kernelFile} $out/kernel
+      cp ${config.system.build.netbootRamdisk}/initrd $out/initrd
+      cp ${config.system.build.ipxe_script} $out/ipxe
+      echo "init=${builtins.unsafeDiscardStringContext config.system.build.toplevel}/init ${toString config.boot.kernelParams}" > $out/cmdline
+
+      nuke-refs $out/kernel
+    '';
+
+    ipxe_script = pkgs.writeTextFile {
+      executable = false;
+      name = "ipxe";
+      text = ''
+        #!ipxe
+        # TODO: MAKE CONFIGURABLE WITH iPXE VARS for CHAINLOAD
+        kernel http://localhost:8000/kernel initrd=initrd init=${builtins.unsafeDiscardStringContext config.system.build.toplevel}/init ${toString config.boot.kernelParams}
+        initrd http://localhost:8000/initrd
+        boot
+      '';
+    };
+
+  };
+
+  formatAttr = "image";
+}
diff --git a/packages/netboot.nix b/packages/netboot.nix
new file mode 100644
index 000000000000..a1b23e6ff0e8
--- /dev/null
+++ b/packages/netboot.nix
@@ -0,0 +1,44 @@
+{ inputs, ... }@flakeContext:
+let
+  netboot = { config, lib, pkgs, ... }: {
+    config = {
+      documentation = {
+        nixos = {
+          enable = false;
+        };
+        doc = {
+          enable = false;
+        };
+      };
+      services = {
+        getty = {
+          greetingLine = ''<<< Welcome to Openmesh Xnode/OS ${config.system.nixos.label} (\m) - \l >>>'';
+        };
+      };
+      environment = {
+        systemPackages = [
+          pkgs.nyancat
+        ];
+      };
+      networking = {
+        hostName = "xnode";
+      };
+      users = {
+        users = {
+          xnode = {
+            isNormalUser = true;
+            password = "xnode";
+          };
+        };
+      };
+    };
+  };
+in
+inputs.nixos-generators.nixosGenerate {
+  system = "x86_64-linux";
+  customFormats = { "netboot" = import ./image/format/netboot.nix; };
+  format = "netboot";
+  modules = [
+    netboot
+  ];
+}
