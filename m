From: "Sean Gilligan" <sean@msgilligan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zulu23: drop
Date: Tue, 01 Jul 2025 19:16:53 +0000
Message-ID: <421587.patch.32d3f4959586@nixpkgs.nixlore.dev>
In-Reply-To: <421587@nixpkgs.nixlore.dev>
References: <421587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421587/commits/32d3f49595866cb08772896794ae0261ac5bf7c1
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zulu23 is EOL and unsupported.
---
 pkgs/development/compilers/zulu/23.nix | 54 --------------------------
 pkgs/top-level/all-packages.nix        |  1 -
 2 files changed, 55 deletions(-)
 delete mode 100644 pkgs/development/compilers/zulu/23.nix

diff --git a/pkgs/development/compilers/zulu/23.nix b/pkgs/development/compilers/zulu/23.nix
deleted file mode 100644
index 512a0f0813d0..000000000000
--- a/pkgs/development/compilers/zulu/23.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  callPackage,
-  enableJavaFX ? false,
-  ...
-}@args:
-
-callPackage ./common.nix (
-  {
-    # Details from https://www.azul.com/downloads/?version=java-23-lts&package=jdk
-    # Note that the latest build may differ by platform
-    dists = {
-      x86_64-linux = {
-        zuluVersion = "23.28.85";
-        jdkVersion = "23.0.0";
-        hash =
-          if enableJavaFX then
-            "sha256-HEQ0lxHsoyHG+ZWIlWsbkqMf/rauARafzWoiElRwekA="
-          else
-            "sha256-a1YPqBMaWkoruNFoSckLyx00LCOZNsowlSn2L3XCDJA=";
-      };
-
-      aarch64-linux = {
-        zuluVersion = "23.28.85";
-        jdkVersion = "23.0.0";
-        hash =
-          if enableJavaFX then
-            throw "JavaFX is not available for aarch64-linux"
-          else
-            "sha256-/i+ch7BMAwMQ1C4e3shp9BHuQ67vVXfmIK1YKs7L24M=";
-      };
-
-      x86_64-darwin = {
-        zuluVersion = "23.28.85";
-        jdkVersion = "23.0.0";
-        hash =
-          if enableJavaFX then
-            "sha256-1/YmLWA/men8jMjnhkZVMf2irf6Tc/5x7UECxqKJcL4="
-          else
-            "sha256-rEr8M3KF9Z95gV8sHqi5lQD2RJjtssZx8Q8goy6danw=";
-      };
-
-      aarch64-darwin = {
-        zuluVersion = "23.28.85";
-        jdkVersion = "23.0.0";
-        hash =
-          if enableJavaFX then
-            "sha256-TumPJoHmvklMlcpF4PFY/Arcdc5fkX5z0xeIuNFxluQ="
-          else
-            "sha256-gFvfJL0RQgIOATLTMdfa+fStUCrdHYC3rxy0j5eNVDc=";
-      };
-    };
-  }
-  // builtins.removeAttrs args [ "callPackage" ]
-)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aaad152d625b..5e703a130019 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6151,7 +6151,6 @@ with pkgs;
   zulu11 = callPackage ../development/compilers/zulu/11.nix { };
   zulu17 = callPackage ../development/compilers/zulu/17.nix { };
   zulu21 = callPackage ../development/compilers/zulu/21.nix { };
-  zulu23 = callPackage ../development/compilers/zulu/23.nix { };
   zulu24 = callPackage ../development/compilers/zulu/24.nix { };
   zulu = zulu21;
 
