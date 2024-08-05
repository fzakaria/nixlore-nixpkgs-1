From: "J" <j@openmesh.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] Support kexec for booting on platforms without ISO or iPXE support
Date: Mon, 05 Aug 2024 04:06:57 +0000
Message-ID: <332392.patch.f26cea290515@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/f26cea290515a975352b3b39e83ae0e3718dd277
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 Makefile          |  3 +++
 flake.nix         |  1 +
 systems/kexec.nix | 57 +++++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 61 insertions(+)
 create mode 100644 systems/kexec.nix

diff --git a/Makefile b/Makefile
index 6809040577e3..7d951a5ab298 100644
--- a/Makefile
+++ b/Makefile
@@ -11,3 +11,6 @@ iso:
 
 netboot:
 	nix build --extra-experimental-features nix-command --extra-experimental-features flakes -L --print-out-paths --show-trace '.#netboot'
+
+kexec:
+	nix build --extra-experimental-features nix-command --extra-experimental-features flakes -L --print-out-paths --show-trace '.#kexec'
diff --git a/flake.nix b/flake.nix
index d80800b83295..c631de1d585d 100644
--- a/flake.nix
+++ b/flake.nix
@@ -15,6 +15,7 @@
         x86_64-linux = {
           iso = import ./systems/iso.nix flakeContext;
           netboot = import ./systems/netboot.nix flakeContext;
+          kexec = import ./systems/kexec.nix flakeContext;
         };
       };
     };
diff --git a/systems/kexec.nix b/systems/kexec.nix
new file mode 100644
index 000000000000..d295430d7ef1
--- /dev/null
+++ b/systems/kexec.nix
@@ -0,0 +1,57 @@
+{ inputs, ... }@flakeContext:
+let
+  kexec = { config, lib, pkgs, ... }: {
+    imports = [
+      ../repo/modules/services/openmesh/xnode/admin.nix
+    ];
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
+        openmesh = {
+          xnode = {
+            admin = {
+              enable = true;
+            };
+          };
+        };
+        getty = {
+          greetingLine = ''<<< Welcome to Openmesh XnodeOS ${config.system.nixos.label} (\m) - \l >>>'';
+        };
+      };
+      environment = {
+        systemPackages = with pkgs; [
+          nyancat
+        ];
+      };
+      kexec = {
+        squashfsCompression = "gzip -Xcompression-level 1";
+      };
+      networking = {
+        hostName = "xnode";
+      };
+      users = {
+        users = {
+          xnode = {
+            isNormalUser = true;
+            password = "xnode";
+            extraGroups = [ "wheel" ];
+          };
+        };
+      };
+    };
+  };
+in
+inputs.nixos-generators.nixosGenerate {
+  system = "x86_64-linux";
+  format = "kexec";
+  modules = [
+    kexec
+  ];
+}
