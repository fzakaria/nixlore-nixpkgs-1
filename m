From: "JuliusFreudenberger" <julius+git@jfreudenberger.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] teleport_17: init at 17.2.1
Date: Fri, 14 Feb 2025 11:12:30 +0000
Message-ID: <382011.patch.10697fc38f62@nixpkgs.nixlore.dev>
In-Reply-To: <382011@nixpkgs.nixlore.dev>
References: <382011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382011/commits/10697fc38f62927aaa9d177c7204ce6d0f138a32
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 86f814fc41eb5ab804b6f2414a84c642e5cb901a)
---
 nixos/tests/teleport.nix             |  3 ++-
 pkgs/servers/teleport/17/default.nix | 11 +++++++++
 pkgs/servers/teleport/default.nix    | 37 +++++++++++++++++++++++++---
 pkgs/top-level/all-packages.nix      |  3 +--
 4 files changed, 47 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/servers/teleport/17/default.nix

diff --git a/nixos/tests/teleport.nix b/nixos/tests/teleport.nix
index 2fb372f6f419..0031986f7de8 100644
--- a/nixos/tests/teleport.nix
+++ b/nixos/tests/teleport.nix
@@ -9,8 +9,9 @@ with import ../lib/testing-python.nix { inherit system pkgs; };
 
 let
   packages = with pkgs; {
-    "default" = teleport;
     "15" = teleport_15;
+    "16" = teleport_16;
+    "17" = teleport_17;
   };
 
   minimal = package: {
diff --git a/pkgs/servers/teleport/17/default.nix b/pkgs/servers/teleport/17/default.nix
new file mode 100644
index 000000000000..c93f925af288
--- /dev/null
+++ b/pkgs/servers/teleport/17/default.nix
@@ -0,0 +1,11 @@
+{ wasm-bindgen-cli, ... }@args:
+import ../generic.nix (
+  args
+  // {
+    version = "17.2.1";
+    hash = "sha256-QlBj3zGnELgQJMIMSZK1YVE3H2hO09Xgdtcw0BML7KQ=";
+    vendorHash = "sha256-Y3og6oifpQIZxkKR1qgD3l06YaCFpSlh/+jN3w0gq7M=";
+    pnpmHash = "sha256-ChRWq0acDzHhm6JK2W3V6LZHlq4vXMxa1AMqiCPIouc=";
+    cargoHash = "sha256-GDwH/2aiqvTbLC8/x/n0yLuU8IEBVpyacN2B+EGwBgE=";
+  }
+)
diff --git a/pkgs/servers/teleport/default.nix b/pkgs/servers/teleport/default.nix
index eb8f6fb4492e..7c8df38e616a 100644
--- a/pkgs/servers/teleport/default.nix
+++ b/pkgs/servers/teleport/default.nix
@@ -1,11 +1,40 @@
-{ callPackages, lib, ... }@args:
+{
+  callPackages,
+  lib,
+  buildGo122Module,
+  buildGo123Module,
+  ...
+}@args:
 let
   f = args: rec {
-    teleport_15 = import ./15 args;
-    teleport_16 = import ./16 args;
+    # wasm-bindgen-cli version must match the version of wasm-bindgen in Cargo.lock
+    teleport_15 = import ./15 (
+      args
+      // {
+        buildGoModule = buildGo122Module;
+      }
+    );
+    teleport_16 = import ./16 (
+      args
+      // {
+        buildGoModule = buildGo122Module;
+      }
+    );
     teleport = teleport_16;
+    teleport_17 = import ./17 (
+      args
+      // {
+        buildGoModule = buildGo123Module;
+      }
+    );
   };
   # Ensure the following callPackages invocation includes everything 'generic' needs.
   f' = lib.setFunctionArgs f (builtins.functionArgs (import ./generic.nix));
 in
-callPackages f' (builtins.removeAttrs args [ "callPackages" ])
+callPackages f' (
+  builtins.removeAttrs args [
+    "callPackages"
+    "buildGo122Module"
+    "buildGo123Module"
+  ]
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 31bcf9ab10d9..6af6ffcd7918 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5432,8 +5432,7 @@ with pkgs;
 
   inherit (callPackages ../servers/teleport {
     inherit (darwin.apple_sdk.frameworks) CoreFoundation Security AppKit;
-    buildGoModule = buildGo122Module;
-  }) teleport_15 teleport_16 teleport;
+  }) teleport_15 teleport_16 teleport_17 teleport;
 
   telepresence = callPackage ../tools/networking/telepresence {
     pythonPackages = python3Packages;
