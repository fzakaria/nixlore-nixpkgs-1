From: "J" <j@openmesh.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] Revert "refactored duplicate nix code"
Date: Mon, 05 Aug 2024 04:06:48 +0000
Message-ID: <332392.patch.80de5d79b7c3@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/80de5d79b7c3d8ace2e14fc982d7dd1b38a96ec6
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 05e3e246e76b75fc0d0f0a2d6351814d8950aabd.
---
 README.md            |  8 +++----
 flake.nix            |  2 --
 packages/default.nix |  4 ----
 packages/iso.nix     | 56 ++++++++++++++++++++++++++++++++++++++++++--
 packages/netboot.nix | 36 ++++++++++++++++++++++++++--
 xnode.nix            | 55 -------------------------------------------
 6 files changed, 92 insertions(+), 69 deletions(-)
 delete mode 100644 packages/default.nix
 delete mode 100644 xnode.nix

diff --git a/README.md b/README.md
index d95a3ff4f53a..6fad9d97e434 100644
--- a/README.md
+++ b/README.md
@@ -10,10 +10,10 @@ You must have the nix package installed for this build to work.
 
 ## testing netboot
 ```
-make clean netboot
-cd result
-python3 -m http.server&
-qemu-system-x86_64 -enable-kvm -m 2G -cpu 2 -serial mon:stdio -net user,bootfile="http://127.0.0.1:8000/ipxe" -net nic -msg timestamp=on
+$ make clean netboot
+$ cd result
+$ python3 -m http.server&
+$ qemu-system-x86_64 -enable-kvm -m 2G -cpu 2 -serial mon:stdio -net user,bootfile="http://127.0.0.1:8000/ipxe" -net nic -msg timestamp=on
 ```
 
 ### FEATURE: SSH-Keys
diff --git a/flake.nix b/flake.nix
index bd101b9fa1b9..3043c7d83300 100644
--- a/flake.nix
+++ b/flake.nix
@@ -6,9 +6,7 @@
   };
   outputs = inputs:
     let
-      xnode =  import ./xnode.nix;
       flakeContext = {
-        inherit xnode;
         inherit inputs;
       };
     in
diff --git a/packages/default.nix b/packages/default.nix
deleted file mode 100644
index d7ee2ba6b894..000000000000
--- a/packages/default.nix
+++ /dev/null
@@ -1,4 +0,0 @@
-{ pkgs, ...}:
-rec {
-  openmesh-core = pkgs.callPackage ./openmesh-core { };
-}
\ No newline at end of file
diff --git a/packages/iso.nix b/packages/iso.nix
index 9107966341ae..233e2b00f456 100644
--- a/packages/iso.nix
+++ b/packages/iso.nix
@@ -1,6 +1,58 @@
-{ inputs, sshPubKey ? "", xnode, ... }@flakeContext:
+{ inputs, sshPubKey ? "", ... }@flakeContext:
 let
-  isoModule = xnode;
+  isoModule = { config, lib, pkgs, ... }: {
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
+        openssh = {
+          enable = true;
+          settings.PasswordAuthentication = false;
+          settings.KbdInteractiveAuthentication = false;
+        };
+      };
+      boot = {
+        loader = {
+          timeout = lib.mkForce 1;
+          grub = {
+            timeoutStyle = lib.mkForce "countdown";
+          };
+        };
+      };
+      isoImage = {
+        forceTextMode = true;
+        makeBiosBootable = true;
+        makeEfiBootable = true;
+        makeUsbBootable = true;
+      };
+      environment = {
+        systemPackages = with pkgs; [
+          prometheus grafana 
+        ];
+      };
+      networking = {
+        hostName = "xnode";
+      };
+      users = {
+        users = {
+          "xnode" = {
+            isNormalUser = true;
+            password = "xnode";
+            openssh.authorizedKeys.keys = [ sshPubKey ]; # Inject a key from environment or through --args
+          };
+        };
+      };
+    };
+  };
 in
 inputs.nixos-generators.nixosGenerate {
   system = "x86_64-linux";
diff --git a/packages/netboot.nix b/packages/netboot.nix
index 25a16f34efbe..a1b23e6ff0e8 100644
--- a/packages/netboot.nix
+++ b/packages/netboot.nix
@@ -1,6 +1,38 @@
-{ inputs, xnode, ... }@flakeContext:
+{ inputs, ... }@flakeContext:
 let
-  netboot = xnode;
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
 in
 inputs.nixos-generators.nixosGenerate {
   system = "x86_64-linux";
diff --git a/xnode.nix b/xnode.nix
deleted file mode 100644
index fe790be92caa..000000000000
--- a/xnode.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{ config, lib, pkgs ? import ./packages, ... }: {
-
-  config = {
-    
-    isoImage = {
-        forceTextMode = true;
-        makeBiosBootable = true;
-        makeEfiBootable = true;
-        makeUsbBootable = true;
-      };
-    documentation = {
-      nixos = {
-        enable = false;
-      };
-      doc = {
-        enable = false;
-      };
-    };
-    services = {
-      getty = {
-        greetingLine = ''<<< Welcome to Openmesh Xnode/OS ${config.system.nixos.label} (\m) - \l >>>'';
-      };
-      openssh = {
-        enable = true;
-        settings.PasswordAuthentication = false;
-        settings.KbdInteractiveAuthentication = false;
-      };
-    };
-    boot = {
-      loader = {
-        timeout = lib.mkForce 1;
-        grub = {
-          timeoutStyle = lib.mkForce "countdown";
-        };
-      };
-    };
-    environment = {
-      systemPackages = with pkgs; [
-        prometheus grafana #openmesh-core
-      ];
-    };
-    networking = {
-      hostName = "xnode";
-    };
-    users = {
-      users = {
-        "xnode" = {
-          isNormalUser = true;
-          password = "xnode";
-          #openssh.authorizedKeys.keys = [ sshPubKey ]; # Inject a key from environment or through --args
-        };
-      };
-    };
-  };
-}
\ No newline at end of file
