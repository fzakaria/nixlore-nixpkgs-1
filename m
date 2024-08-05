From: "harrys522" <hsackman@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] refactored duplicate nix code
Date: Mon, 05 Aug 2024 04:06:40 +0000
Message-ID: <332392.patch.05e3e246e76b@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/05e3e246e76b75fc0d0f0a2d6351814d8950aabd
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 README.md            |  8 +++----
 flake.nix            |  2 ++
 packages/default.nix |  4 ++++
 packages/iso.nix     | 56 ++------------------------------------------
 packages/netboot.nix | 36 ++--------------------------
 xnode.nix            | 55 +++++++++++++++++++++++++++++++++++++++++++
 6 files changed, 69 insertions(+), 92 deletions(-)
 create mode 100644 packages/default.nix
 create mode 100644 xnode.nix

diff --git a/README.md b/README.md
index 6fad9d97e434..d95a3ff4f53a 100644
--- a/README.md
+++ b/README.md
@@ -10,10 +10,10 @@ You must have the nix package installed for this build to work.
 
 ## testing netboot
 ```
-$ make clean netboot
-$ cd result
-$ python3 -m http.server&
-$ qemu-system-x86_64 -enable-kvm -m 2G -cpu 2 -serial mon:stdio -net user,bootfile="http://127.0.0.1:8000/ipxe" -net nic -msg timestamp=on
+make clean netboot
+cd result
+python3 -m http.server&
+qemu-system-x86_64 -enable-kvm -m 2G -cpu 2 -serial mon:stdio -net user,bootfile="http://127.0.0.1:8000/ipxe" -net nic -msg timestamp=on
 ```
 
 ### FEATURE: SSH-Keys
diff --git a/flake.nix b/flake.nix
index 3043c7d83300..bd101b9fa1b9 100644
--- a/flake.nix
+++ b/flake.nix
@@ -6,7 +6,9 @@
   };
   outputs = inputs:
     let
+      xnode =  import ./xnode.nix;
       flakeContext = {
+        inherit xnode;
         inherit inputs;
       };
     in
diff --git a/packages/default.nix b/packages/default.nix
new file mode 100644
index 000000000000..d7ee2ba6b894
--- /dev/null
+++ b/packages/default.nix
@@ -0,0 +1,4 @@
+{ pkgs, ...}:
+rec {
+  openmesh-core = pkgs.callPackage ./openmesh-core { };
+}
\ No newline at end of file
diff --git a/packages/iso.nix b/packages/iso.nix
index 233e2b00f456..9107966341ae 100644
--- a/packages/iso.nix
+++ b/packages/iso.nix
@@ -1,58 +1,6 @@
-{ inputs, sshPubKey ? "", ... }@flakeContext:
+{ inputs, sshPubKey ? "", xnode, ... }@flakeContext:
 let
-  isoModule = { config, lib, pkgs, ... }: {
-    config = {
-      documentation = {
-        nixos = {
-          enable = false;
-        };
-        doc = {
-          enable = false;
-        };
-      };
-      services = {
-        getty = {
-          greetingLine = ''<<< Welcome to Openmesh Xnode/OS ${config.system.nixos.label} (\m) - \l >>>'';
-        };
-        openssh = {
-          enable = true;
-          settings.PasswordAuthentication = false;
-          settings.KbdInteractiveAuthentication = false;
-        };
-      };
-      boot = {
-        loader = {
-          timeout = lib.mkForce 1;
-          grub = {
-            timeoutStyle = lib.mkForce "countdown";
-          };
-        };
-      };
-      isoImage = {
-        forceTextMode = true;
-        makeBiosBootable = true;
-        makeEfiBootable = true;
-        makeUsbBootable = true;
-      };
-      environment = {
-        systemPackages = with pkgs; [
-          prometheus grafana 
-        ];
-      };
-      networking = {
-        hostName = "xnode";
-      };
-      users = {
-        users = {
-          "xnode" = {
-            isNormalUser = true;
-            password = "xnode";
-            openssh.authorizedKeys.keys = [ sshPubKey ]; # Inject a key from environment or through --args
-          };
-        };
-      };
-    };
-  };
+  isoModule = xnode;
 in
 inputs.nixos-generators.nixosGenerate {
   system = "x86_64-linux";
diff --git a/packages/netboot.nix b/packages/netboot.nix
index a1b23e6ff0e8..25a16f34efbe 100644
--- a/packages/netboot.nix
+++ b/packages/netboot.nix
@@ -1,38 +1,6 @@
-{ inputs, ... }@flakeContext:
+{ inputs, xnode, ... }@flakeContext:
 let
-  netboot = { config, lib, pkgs, ... }: {
-    config = {
-      documentation = {
-        nixos = {
-          enable = false;
-        };
-        doc = {
-          enable = false;
-        };
-      };
-      services = {
-        getty = {
-          greetingLine = ''<<< Welcome to Openmesh Xnode/OS ${config.system.nixos.label} (\m) - \l >>>'';
-        };
-      };
-      environment = {
-        systemPackages = [
-          pkgs.nyancat
-        ];
-      };
-      networking = {
-        hostName = "xnode";
-      };
-      users = {
-        users = {
-          xnode = {
-            isNormalUser = true;
-            password = "xnode";
-          };
-        };
-      };
-    };
-  };
+  netboot = xnode;
 in
 inputs.nixos-generators.nixosGenerate {
   system = "x86_64-linux";
diff --git a/xnode.nix b/xnode.nix
new file mode 100644
index 000000000000..fe790be92caa
--- /dev/null
+++ b/xnode.nix
@@ -0,0 +1,55 @@
+{ config, lib, pkgs ? import ./packages, ... }: {
+
+  config = {
+    
+    isoImage = {
+        forceTextMode = true;
+        makeBiosBootable = true;
+        makeEfiBootable = true;
+        makeUsbBootable = true;
+      };
+    documentation = {
+      nixos = {
+        enable = false;
+      };
+      doc = {
+        enable = false;
+      };
+    };
+    services = {
+      getty = {
+        greetingLine = ''<<< Welcome to Openmesh Xnode/OS ${config.system.nixos.label} (\m) - \l >>>'';
+      };
+      openssh = {
+        enable = true;
+        settings.PasswordAuthentication = false;
+        settings.KbdInteractiveAuthentication = false;
+      };
+    };
+    boot = {
+      loader = {
+        timeout = lib.mkForce 1;
+        grub = {
+          timeoutStyle = lib.mkForce "countdown";
+        };
+      };
+    };
+    environment = {
+      systemPackages = with pkgs; [
+        prometheus grafana #openmesh-core
+      ];
+    };
+    networking = {
+      hostName = "xnode";
+    };
+    users = {
+      users = {
+        "xnode" = {
+          isNormalUser = true;
+          password = "xnode";
+          #openssh.authorizedKeys.keys = [ sshPubKey ]; # Inject a key from environment or through --args
+        };
+      };
+    };
+  };
+}
\ No newline at end of file
