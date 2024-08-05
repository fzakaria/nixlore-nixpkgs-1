From: "J" <j@openmesh.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] Initial basic setup of Xnode/OS NixOS derivation and build system
Date: Mon, 05 Aug 2024 04:06:11 +0000
Message-ID: <332392.patch.a1684c28bd75@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/a1684c28bd75a1619be6f5397e2a9cebadc4f0c4
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .gitignore       |  1 +
 Makefile         | 12 ++++++++
 README.md        |  4 +++
 flake.lock       | 77 ++++++++++++++++++++++++++++++++++++++++++++++++
 flake.nix        | 20 +++++++++++++
 packages/iso.nix | 35 ++++++++++++++++++++++
 6 files changed, 149 insertions(+)
 create mode 100644 .gitignore
 create mode 100644 Makefile
 create mode 100644 flake.lock
 create mode 100644 flake.nix
 create mode 100644 packages/iso.nix

diff --git a/.gitignore b/.gitignore
new file mode 100644
index 000000000000..b2be92b7db01
--- /dev/null
+++ b/.gitignore
@@ -0,0 +1 @@
+result
diff --git a/Makefile b/Makefile
new file mode 100644
index 000000000000..2dc66c193469
--- /dev/null
+++ b/Makefile
@@ -0,0 +1,12 @@
+.PHONY: clean iso all
+
+clean:
+	rm -rf result
+
+iso:
+	nix build '.#iso'
+
+install:
+	sudo cp result/iso/nixos.iso ~/Downloads/nixos.iso
+
+all: clean iso
diff --git a/README.md b/README.md
index 59d05e29e58f..d51d8431f56f 100644
--- a/README.md
+++ b/README.md
@@ -1,2 +1,6 @@
 # xnode-os
 XnodeOS is a modularised configurable operating-system for servers built on NixOS, you can find all of our nix flakes and modules here.
+
+## building
+1. `make clean`
+2. `make iso`
diff --git a/flake.lock b/flake.lock
new file mode 100644
index 000000000000..d3d22f527cc4
--- /dev/null
+++ b/flake.lock
@@ -0,0 +1,77 @@
+{
+  "nodes": {
+    "nixlib": {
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
+    "nixos-generators": {
+      "inputs": {
+        "nixlib": "nixlib",
+        "nixpkgs": "nixpkgs"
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
+    "nixpkgs": {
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
+    "nixpkgs_2": {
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
+    "root": {
+      "inputs": {
+        "nixos-generators": "nixos-generators",
+        "nixpkgs": "nixpkgs_2"
+      }
+    }
+  },
+  "root": "root",
+  "version": 7
+}
diff --git a/flake.nix b/flake.nix
new file mode 100644
index 000000000000..cf09f6339976
--- /dev/null
+++ b/flake.nix
@@ -0,0 +1,20 @@
+{
+  description = "Xnode OS";
+  inputs = {
+    nixpkgs.url = "flake:nixpkgs/nixpkgs-unstable";
+    nixos-generators.url = "github:nix-community/nixos-generators";
+  };
+  outputs = inputs:
+    let
+      flakeContext = {
+        inherit inputs;
+      };
+    in
+    {
+      packages = {
+        x86_64-linux = {
+          iso = import ./packages/iso.nix flakeContext;
+        };
+      };
+    };
+}
diff --git a/packages/iso.nix b/packages/iso.nix
new file mode 100644
index 000000000000..134f79f90cfa
--- /dev/null
+++ b/packages/iso.nix
@@ -0,0 +1,35 @@
+{ inputs, ... }@flakeContext:
+let
+  isoModule = { config, lib, pkgs, ... }: {
+    config = {
+      boot = {
+        loader = {
+          timeout = lib.mkForce 1;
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
+  format = "iso";
+  modules = [
+    isoModule
+  ];
+}
