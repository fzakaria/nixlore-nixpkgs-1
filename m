From: "Wroclaw" <wroclaw223@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] nixos/tools: add flake template
Date: Tue, 16 Jul 2024 20:50:15 +0000
Message-ID: <327740.patch.42606bf9e2e0@nixpkgs.nixlore.dev>
In-Reply-To: <327740@nixpkgs.nixlore.dev>
References: <327740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327740/commits/42606bf9e2e0799e9550bd05fee98b98b1c8f1cc
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../config-templates/flake-stable/flake.nix    | 16 ++++++++++++++++
 .../config-templates/flake-unstable/flake.nix  | 16 ++++++++++++++++
 .../tools/config-templates/flake.alias         |  1 +
 nixos/modules/installer/tools/tools.nix        | 18 +++++++++++++++++-
 4 files changed, 50 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/installer/tools/config-templates/flake-stable/flake.nix
 create mode 100644 nixos/modules/installer/tools/config-templates/flake-unstable/flake.nix
 create mode 100644 nixos/modules/installer/tools/config-templates/flake.alias

diff --git a/nixos/modules/installer/tools/config-templates/flake-stable/flake.nix b/nixos/modules/installer/tools/config-templates/flake-stable/flake.nix
new file mode 100644
index 000000000000..9f7e7d58b009
--- /dev/null
+++ b/nixos/modules/installer/tools/config-templates/flake-stable/flake.nix
@@ -0,0 +1,16 @@
+{
+  inputs = {
+    nixpkgs.url = "github:NixOS/nixpkgs/nixos-@stableVersion@";
+  };
+  outputs = { nixpkgs, self, ... } @ inputs: {
+    nixosConfigurations."@hostname@" = nixpkgs.lib.nixosSystem {
+      system = "@hostPlatformSystem@";
+      modules = [
+        ./configuration.nix
+      ];
+      specialArgs = {
+        inherit inputs self;
+      };
+    };
+  };
+}
diff --git a/nixos/modules/installer/tools/config-templates/flake-unstable/flake.nix b/nixos/modules/installer/tools/config-templates/flake-unstable/flake.nix
new file mode 100644
index 000000000000..69ff0e5bdab0
--- /dev/null
+++ b/nixos/modules/installer/tools/config-templates/flake-unstable/flake.nix
@@ -0,0 +1,16 @@
+{
+  inputs = {
+    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
+  };
+  outputs = { nixpkgs, self, ... } @ inputs: {
+    nixosConfigurations."@hostname@" = nixpkgs.lib.nixosSystem {
+      system = "@hostPlatformSystem@";
+      modules = [
+        ./configuration.nix
+      ];
+      specialArgs = {
+        inherit inputs self;
+      };
+    };
+  };
+}
diff --git a/nixos/modules/installer/tools/config-templates/flake.alias b/nixos/modules/installer/tools/config-templates/flake.alias
new file mode 100644
index 000000000000..fb45787dac50
--- /dev/null
+++ b/nixos/modules/installer/tools/config-templates/flake.alias
@@ -0,0 +1 @@
+flake-@stable@
diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
index da78a2f03877..5bc5e35fcdb8 100644
--- a/nixos/modules/installer/tools/tools.nix
+++ b/nixos/modules/installer/tools/tools.nix
@@ -49,7 +49,9 @@ let
     inherit (config.system.nixos-generate-config) configuration desktopConfiguration;
     xserverEnabled = config.services.xserver.enable;
     manPage = ./manpages/nixos-generate-config.8;
-    templateDir = pkgs.substituteAllFiles {
+    templateDir = let
+      areWeUnstable = lib.hasSuffix "-unstable" config.system.defaultChannel;
+    in pkgs.substituteAllFiles {
       name = "nixos-generate-config-templates";
       src = ./config-templates;
       files = let
@@ -70,6 +72,20 @@ let
 
       inherit (nixos-generate-config) hostPlatformSystem;
       hostname = config.networking.hostName;
+      stable = if areWeUnstable then "unstable" else "stable";
+      stableVersion = let
+        currentVersion = lib.sublist 0 2 (lib.versions.splitVersion lib.version);
+        previousVersion = if (lib.toInt (lib.elemAt currentVersion 1)) > 6 then
+          [
+            (lib.elemAt currentVersion 0)
+            (lib.fixedWidthNumber 2 (lib.toInt (lib.elemAt currentVersion 1) - 6))
+          ]
+        else
+          [
+            ((lib.toInt (lib.elemAt currentVersion 0) - 1))
+            (lib.fixedWidthNumber 2 (lib.toInt (lib.elemAt currentVersion 1) + 6))
+          ];
+      in lib.concatStringsSep "." (if areWeUnstable then previousVersion else currentVersion);
     };
   };
 
