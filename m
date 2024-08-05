From: "harrys522" <hsackman@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] Use external package repo (testing for extra pkgs).
Date: Mon, 05 Aug 2024 04:06:45 +0000
Message-ID: <332392.patch.27caee5bbcc2@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/27caee5bbcc2d817a82fe26088e4c954bec16872
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 flake.lock       | 67 ++++++------------------------------------------
 flake.nix        |  3 ++-
 packages/iso.nix | 64 ++-------------------------------------------
 xnode.nix        |  2 +-
 4 files changed, 13 insertions(+), 123 deletions(-)

diff --git a/flake.lock b/flake.lock
index d54e3c431398..b0fd69458214 100644
--- a/flake.lock
+++ b/flake.lock
@@ -15,21 +15,6 @@
         "type": "github"
       }
     },
-    "nixlib_2": {
-      "locked": {
-        "lastModified": 1711846064,
-        "narHash": "sha256-cqfX0QJNEnge3a77VnytM0Q6QZZ0DziFXt6tSCV8ZSc=",
-        "owner": "nix-community",
-        "repo": "nixpkgs.lib",
-        "rev": "90b1a963ff84dc532db92f678296ff2499a60a87",
-        "type": "github"
-      },
-      "original": {
-        "owner": "nix-community",
-        "repo": "nixpkgs.lib",
-        "type": "github"
-      }
-    },
     "nixos-generators": {
       "inputs": {
         "nixlib": "nixlib",
@@ -49,25 +34,6 @@
         "type": "github"
       }
     },
-    "nixos-generators_2": {
-      "inputs": {
-        "nixlib": "nixlib_2",
-        "nixpkgs": "nixpkgs_3"
-      },
-      "locked": {
-        "lastModified": 1712191720,
-        "narHash": "sha256-xXtSSnVHURHsxLQO30dzCKW5NJVGV/umdQPmFjPFMVA=",
-        "owner": "nix-community",
-        "repo": "nixos-generators",
-        "rev": "0c15e76bed5432d7775a22e8d22059511f59d23a",
-        "type": "github"
-      },
-      "original": {
-        "owner": "nix-community",
-        "repo": "nixos-generators",
-        "type": "github"
-      }
-    },
     "nixpkgs": {
       "locked": {
         "lastModified": 1712090461,
@@ -100,22 +66,6 @@
       }
     },
     "nixpkgs_3": {
-      "locked": {
-        "lastModified": 1712090461,
-        "narHash": "sha256-PAfFp+YEKpkzwz6ruXQMvTa1puO4ySSu2G4Sp/jkCc8=",
-        "owner": "NixOS",
-        "repo": "nixpkgs",
-        "rev": "e976fa8f49c35cf28496301a1ef2aa23ad576b56",
-        "type": "github"
-      },
-      "original": {
-        "owner": "NixOS",
-        "ref": "nixpkgs-unstable",
-        "repo": "nixpkgs",
-        "type": "github"
-      }
-    },
-    "nixpkgs_4": {
       "locked": {
         "lastModified": 1712222121,
         "narHash": "sha256-8f3glF4uwsPlDvaKDRgXD9xGe4YoCH4jA8ICxy/NbCo=",
@@ -139,20 +89,19 @@
     },
     "xnodepkgs": {
       "inputs": {
-        "nixos-generators": "nixos-generators_2",
-        "nixpkgs": "nixpkgs_4"
+        "nixpkgs": "nixpkgs_3"
       },
       "locked": {
-        "lastModified": 1717143526,
-        "narHash": "sha256-HXAnijexE8c2W1/p33jRslHJMIa9TTAAHRjKfgnR5UY=",
-        "owner": "Openmesh-Network",
-        "repo": "XnodeOS",
-        "rev": "1fe1f3797c16b2af73430feeecf0d669df8fe625",
+        "lastModified": 1717211961,
+        "narHash": "sha256-yE2VYuEjJd8/bVtiylNtuv3zezCuWULW0YumpQ88Nr8=",
+        "owner": "harrys522",
+        "repo": "my-nix-pkgs",
+        "rev": "9706d282e509e1349ee8a0636c5757fd6832e710",
         "type": "github"
       },
       "original": {
-        "owner": "Openmesh-Network",
-        "repo": "XnodeOS",
+        "owner": "harrys522",
+        "repo": "my-nix-pkgs",
         "type": "github"
       }
     }
diff --git a/flake.nix b/flake.nix
index d0ba9050a539..14dcc26a5e1f 100644
--- a/flake.nix
+++ b/flake.nix
@@ -3,11 +3,12 @@
   inputs = {
     nixpkgs.url = "flake:nixpkgs/nixpkgs-unstable";
     nixos-generators.url = "github:nix-community/nixos-generators";
-    xnodepkgs.url = "github:Openmesh-Network/XnodeOS";
+    xnodepkgs.url = "github:harrys522/my-nix-pkgs";
   };
   outputs = inputs:
     let
       flakeContext = {
+        inherit xnode;
         inherit inputs;
       };
     in
diff --git a/packages/iso.nix b/packages/iso.nix
index 27481f6cf70a..8a59665a8071 100644
--- a/packages/iso.nix
+++ b/packages/iso.nix
@@ -1,65 +1,6 @@
-<<<<<<< Updated upstream
-{ inputs, sshPubKey ? "", ... }@flakeContext:
+{ inputs, ... }@flakeContext:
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
-        systemPackages = [
-          pkgs.prometheus pkgs.grafana pkgs.kubo #pkgs.openmesh-core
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
-            extraGroups = [ "wheel" ];
-          };
-        };
-      };
-    };
-  };
-=======
-{ inputs, xnode, ... }@flakeContext:
-let
-  isoModule = xnode inputs.xnodepkgs;
->>>>>>> Stashed changes
+  isoModule = xnode;
 in
 inputs.nixos-generators.nixosGenerate {
   system = "x86_64-linux";
@@ -68,4 +9,3 @@ inputs.nixos-generators.nixosGenerate {
     isoModule
   ];
 }
-  
\ No newline at end of file
diff --git a/xnode.nix b/xnode.nix
index 66ce51c61758..b80c54cbfc85 100644
--- a/xnode.nix
+++ b/xnode.nix
@@ -1,4 +1,4 @@
-{ config, lib, pkgs, ... }@xnodepkgs: {
+{ config, lib, pkgs, ... }: {
 
   config = {
     isoImage = {
