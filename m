From: "harrys522" <hsackman@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] Created service module for Xnode Admin service package.
Date: Mon, 05 Aug 2024 04:06:35 +0000
Message-ID: <332392.patch.acd0c6bd2c83@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/acd0c6bd2c83cad8b0df4b498a89b8b58a8df927
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 packages/iso.nix                         |  5 ++-
 packages/xnode-admin-service/default.nix | 35 -----------------
 packages/xnode-admin/default.nix         | 35 +++++++++++++++++
 services/xnode-admin.nix                 | 48 ++++++++++++++++++++++++
 4 files changed, 86 insertions(+), 37 deletions(-)
 delete mode 100644 packages/xnode-admin-service/default.nix
 create mode 100644 packages/xnode-admin/default.nix
 create mode 100644 services/xnode-admin.nix

diff --git a/packages/iso.nix b/packages/iso.nix
index 233e2b00f456..c3b09108df85 100644
--- a/packages/iso.nix
+++ b/packages/iso.nix
@@ -35,8 +35,8 @@ let
         makeUsbBootable = true;
       };
       environment = {
-        systemPackages = with pkgs; [
-          prometheus grafana 
+        systemPackages = [
+          pkgs.prometheus pkgs.grafana pkgs.kubo #pkgs.openmesh-core
         ];
       };
       networking = {
@@ -61,3 +61,4 @@ inputs.nixos-generators.nixosGenerate {
     isoModule
   ];
 }
+  
\ No newline at end of file
diff --git a/packages/xnode-admin-service/default.nix b/packages/xnode-admin-service/default.nix
deleted file mode 100644
index 09a29d351c4d..000000000000
--- a/packages/xnode-admin-service/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ pkgs ? import <nixpkgs> { system = builtins.currentSystem; }
-, lib ? pkgs.lib
-, stdenv ? pkgs.stdenv
-, python3Packages ? pkgs.python3Packages
-, fetchFromGitHub ? pkgs.fetchFromGitHub
-}:
-
-python3Packages.buildPythonPackage rec {
-  pname = "xnode-admin";
-  version = "0.0.0";
-  format = "pyproject";
-
-  src = fetchFromGitHub {
-    owner = "Openmesh-Network";
-    repo = pname;
-    rev = "8a6e20a74ee62ea88d3374d94de3dad7fa1abdb6";
-    sha256 = "1a16kf0rxvjmwhwgmflk3qffjcs82h3svm3z81xm9cqb7mhj4vbq"; # Unfinished commit
-  };
-
-  nativeBuildInputs = [
-    pkgs.python311Packages.hatchling
-  ];
-
-  propagatedBuildInputs = [
-    pkgs.python311Packages.gitpython
-  ];
-
-
-  meta = with lib; {
-      homepage = "https://openmesh.network/";
-      description = "Agent service for Xnode reconfiguration and management";
-      #license = with licenses; [ x ];
-      maintainers = with maintainers; [ harrys522 ];
-    };
-}
\ No newline at end of file
diff --git a/packages/xnode-admin/default.nix b/packages/xnode-admin/default.nix
new file mode 100644
index 000000000000..09a29d351c4d
--- /dev/null
+++ b/packages/xnode-admin/default.nix
@@ -0,0 +1,35 @@
+{ pkgs ? import <nixpkgs> { system = builtins.currentSystem; }
+, lib ? pkgs.lib
+, stdenv ? pkgs.stdenv
+, python3Packages ? pkgs.python3Packages
+, fetchFromGitHub ? pkgs.fetchFromGitHub
+}:
+
+python3Packages.buildPythonPackage rec {
+  pname = "xnode-admin";
+  version = "0.0.0";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "Openmesh-Network";
+    repo = pname;
+    rev = "8a6e20a74ee62ea88d3374d94de3dad7fa1abdb6";
+    sha256 = "1a16kf0rxvjmwhwgmflk3qffjcs82h3svm3z81xm9cqb7mhj4vbq"; # Unfinished commit
+  };
+
+  nativeBuildInputs = [
+    pkgs.python311Packages.hatchling
+  ];
+
+  propagatedBuildInputs = [
+    pkgs.python311Packages.gitpython
+  ];
+
+
+  meta = with lib; {
+      homepage = "https://openmesh.network/";
+      description = "Agent service for Xnode reconfiguration and management";
+      #license = with licenses; [ x ];
+      maintainers = with maintainers; [ harrys522 ];
+    };
+}
\ No newline at end of file
diff --git a/services/xnode-admin.nix b/services/xnode-admin.nix
new file mode 100644
index 000000000000..8fa597e1a5a5
--- /dev/null
+++ b/services/xnode-admin.nix
@@ -0,0 +1,48 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.xnode-admin;
+  package = cfg.package;
+
+in 
+{
+  meta.maintainers = with maintainers; [ harrys522 ];
+
+  options.services.xnode-admin = {
+    enable = mkEnableOption "Management service for Xnode";
+
+    localDir = mkOption {
+      type = types.str;
+      default = "/xnode/config";
+      description = "Local repository for nix configurations, typically a cloned git repository.";
+    };
+
+    package = mkOption {
+      type = types.package;
+      default = pkgs.xnode.pkgs.xnode-admin;
+      description = "Specify xnode-admin package to use";
+    };
+
+    remoteDir = mkOption {
+      type = types.str;
+      default = "openmesh.network/xnode/";
+      description = "The remote repository to pull down a configuration from.";
+    };
+
+    searchInterval = mkOption {
+      type = types.int;
+      default = 120;
+      description = "Number of seconds between fetching for changes to configuration.";
+    };
+
+    serviceConfig = {
+      DynamicUser = true;
+      Restart = "always";
+      ExecStart = "${package}/src/nix_rebuilder.py \
+                  ${localDir} ${remoteDir} ${searchInterval}         
+                  ";
+    };
+  };
+}
\ No newline at end of file
