From: "harrys522" <hsackman@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] WIP import packages and services locally
Date: Mon, 05 Aug 2024 04:06:44 +0000
Message-ID: <332392.patch.cbbb3fbd9dcc@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/cbbb3fbd9dccc4fe15bfc6a8dbaaaff4c826266c
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 flake.lock               | 87 +++++++++++++++++++++++++++++++++++++++-
 flake.nix                |  1 +
 packages/default.nix     |  6 +++
 packages/iso.nix         |  6 +++
 services/xnode-admin.nix |  1 -
 xnode.nix                | 57 ++++++++++++++++++++++++++
 6 files changed, 156 insertions(+), 2 deletions(-)
 create mode 100644 packages/default.nix
 create mode 100644 xnode.nix

diff --git a/flake.lock b/flake.lock
index d3d22f527cc4..d54e3c431398 100644
--- a/flake.lock
+++ b/flake.lock
@@ -15,6 +15,21 @@
         "type": "github"
       }
     },
+    "nixlib_2": {
+      "locked": {
+        "lastModified": 1711846064,
+        "narHash": "sha256-cqfX0QJNEnge3a77VnytM0Q6QZZ0DziFXt6tSCV8ZSc=",
+        "owner": "nix-community",
+        "repo": "nixpkgs.lib",
+        "rev": "90b1a963ff84dc532db92f678296ff2499a60a87",
+        "type": "github"
+      },
+      "original": {
+        "owner": "nix-community",
+        "repo": "nixpkgs.lib",
+        "type": "github"
+      }
+    },
     "nixos-generators": {
       "inputs": {
         "nixlib": "nixlib",
@@ -34,6 +49,25 @@
         "type": "github"
       }
     },
+    "nixos-generators_2": {
+      "inputs": {
+        "nixlib": "nixlib_2",
+        "nixpkgs": "nixpkgs_3"
+      },
+      "locked": {
+        "lastModified": 1712191720,
+        "narHash": "sha256-xXtSSnVHURHsxLQO30dzCKW5NJVGV/umdQPmFjPFMVA=",
+        "owner": "nix-community",
+        "repo": "nixos-generators",
+        "rev": "0c15e76bed5432d7775a22e8d22059511f59d23a",
+        "type": "github"
+      },
+      "original": {
+        "owner": "nix-community",
+        "repo": "nixos-generators",
+        "type": "github"
+      }
+    },
     "nixpkgs": {
       "locked": {
         "lastModified": 1712090461,
@@ -65,10 +99,61 @@
         "type": "indirect"
       }
     },
+    "nixpkgs_3": {
+      "locked": {
+        "lastModified": 1712090461,
+        "narHash": "sha256-PAfFp+YEKpkzwz6ruXQMvTa1puO4ySSu2G4Sp/jkCc8=",
+        "owner": "NixOS",
+        "repo": "nixpkgs",
+        "rev": "e976fa8f49c35cf28496301a1ef2aa23ad576b56",
+        "type": "github"
+      },
+      "original": {
+        "owner": "NixOS",
+        "ref": "nixpkgs-unstable",
+        "repo": "nixpkgs",
+        "type": "github"
+      }
+    },
+    "nixpkgs_4": {
+      "locked": {
+        "lastModified": 1712222121,
+        "narHash": "sha256-8f3glF4uwsPlDvaKDRgXD9xGe4YoCH4jA8ICxy/NbCo=",
+        "owner": "NixOS",
+        "repo": "nixpkgs",
+        "rev": "23ff7d9dc4f3d553939e7bfe0d2667198f993536",
+        "type": "github"
+      },
+      "original": {
+        "id": "nixpkgs",
+        "ref": "nixpkgs-unstable",
+        "type": "indirect"
+      }
+    },
     "root": {
       "inputs": {
         "nixos-generators": "nixos-generators",
-        "nixpkgs": "nixpkgs_2"
+        "nixpkgs": "nixpkgs_2",
+        "xnodepkgs": "xnodepkgs"
+      }
+    },
+    "xnodepkgs": {
+      "inputs": {
+        "nixos-generators": "nixos-generators_2",
+        "nixpkgs": "nixpkgs_4"
+      },
+      "locked": {
+        "lastModified": 1717143526,
+        "narHash": "sha256-HXAnijexE8c2W1/p33jRslHJMIa9TTAAHRjKfgnR5UY=",
+        "owner": "Openmesh-Network",
+        "repo": "XnodeOS",
+        "rev": "1fe1f3797c16b2af73430feeecf0d669df8fe625",
+        "type": "github"
+      },
+      "original": {
+        "owner": "Openmesh-Network",
+        "repo": "XnodeOS",
+        "type": "github"
       }
     }
   },
diff --git a/flake.nix b/flake.nix
index cf09f6339976..d0ba9050a539 100644
--- a/flake.nix
+++ b/flake.nix
@@ -3,6 +3,7 @@
   inputs = {
     nixpkgs.url = "flake:nixpkgs/nixpkgs-unstable";
     nixos-generators.url = "github:nix-community/nixos-generators";
+    xnodepkgs.url = "github:Openmesh-Network/XnodeOS";
   };
   outputs = inputs:
     let
diff --git a/packages/default.nix b/packages/default.nix
new file mode 100644
index 000000000000..0e2abae036fe
--- /dev/null
+++ b/packages/default.nix
@@ -0,0 +1,6 @@
+{ pkgs, ...}:
+
+rec {
+  openmesh-core = pkgs.callPackage ./openmesh-core { };
+  xnode-admin = pkgs.callPackage ./xnode-admin { };
+}
\ No newline at end of file
diff --git a/packages/iso.nix b/packages/iso.nix
index c29e07723144..27481f6cf70a 100644
--- a/packages/iso.nix
+++ b/packages/iso.nix
@@ -1,3 +1,4 @@
+<<<<<<< Updated upstream
 { inputs, sshPubKey ? "", ... }@flakeContext:
 let
   isoModule = { config, lib, pkgs, ... }: {
@@ -54,6 +55,11 @@ let
       };
     };
   };
+=======
+{ inputs, xnode, ... }@flakeContext:
+let
+  isoModule = xnode inputs.xnodepkgs;
+>>>>>>> Stashed changes
 in
 inputs.nixos-generators.nixosGenerate {
   system = "x86_64-linux";
diff --git a/services/xnode-admin.nix b/services/xnode-admin.nix
index b5a4a2223aba..4c84b4d2bf2d 100644
--- a/services/xnode-admin.nix
+++ b/services/xnode-admin.nix
@@ -5,7 +5,6 @@ with lib;
 let
   cfg = config.services.xnode-admin;
   package = cfg.package;
-
 in 
 {
   meta.maintainers = with maintainers; [ harrys522 ];
diff --git a/xnode.nix b/xnode.nix
new file mode 100644
index 000000000000..66ce51c61758
--- /dev/null
+++ b/xnode.nix
@@ -0,0 +1,57 @@
+{ config, lib, pkgs, ... }@xnodepkgs: {
+
+  config = {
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
+      #xnode-admin = {
+      #  enable = true;
+      #};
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
+        prometheus grafana xnode-admin openmesh-core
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
