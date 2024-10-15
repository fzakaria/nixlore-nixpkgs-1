From: =?utf-8?q?Fabi=C3=A1n_Heredia_Montiel?= <fabianhjr@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zulu23: nixfmt
Date: Tue, 15 Oct 2024 20:24:42 +0000
Message-ID: <348875.patch.c224733b8333@nixpkgs.nixlore.dev>
In-Reply-To: <348875@nixpkgs.nixlore.dev>
References: <348875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348875/commits/c224733b8333a8a61436680097c27ebc10fa2aec
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/zulu/23.nix | 84 +++++++++++++++-----------
 1 file changed, 48 insertions(+), 36 deletions(-)

diff --git a/pkgs/development/compilers/zulu/23.nix b/pkgs/development/compilers/zulu/23.nix
index 3208944f981f..512a0f0813d0 100644
--- a/pkgs/development/compilers/zulu/23.nix
+++ b/pkgs/development/compilers/zulu/23.nix
@@ -1,42 +1,54 @@
-{ callPackage
-, enableJavaFX ? false
-, ...
+{
+  callPackage,
+  enableJavaFX ? false,
+  ...
 }@args:
 
-callPackage ./common.nix ({
-  # Details from https://www.azul.com/downloads/?version=java-23-lts&package=jdk
-  # Note that the latest build may differ by platform
-  dists = {
-    x86_64-linux = {
-      zuluVersion = "23.28.85";
-      jdkVersion = "23.0.0";
-      hash =
-        if enableJavaFX then "sha256-HEQ0lxHsoyHG+ZWIlWsbkqMf/rauARafzWoiElRwekA="
-        else "sha256-a1YPqBMaWkoruNFoSckLyx00LCOZNsowlSn2L3XCDJA=";
-    };
+callPackage ./common.nix (
+  {
+    # Details from https://www.azul.com/downloads/?version=java-23-lts&package=jdk
+    # Note that the latest build may differ by platform
+    dists = {
+      x86_64-linux = {
+        zuluVersion = "23.28.85";
+        jdkVersion = "23.0.0";
+        hash =
+          if enableJavaFX then
+            "sha256-HEQ0lxHsoyHG+ZWIlWsbkqMf/rauARafzWoiElRwekA="
+          else
+            "sha256-a1YPqBMaWkoruNFoSckLyx00LCOZNsowlSn2L3XCDJA=";
+      };
 
-    aarch64-linux = {
-      zuluVersion = "23.28.85";
-      jdkVersion = "23.0.0";
-      hash =
-        if enableJavaFX then throw "JavaFX is not available for aarch64-linux"
-        else "sha256-/i+ch7BMAwMQ1C4e3shp9BHuQ67vVXfmIK1YKs7L24M=";
-    };
+      aarch64-linux = {
+        zuluVersion = "23.28.85";
+        jdkVersion = "23.0.0";
+        hash =
+          if enableJavaFX then
+            throw "JavaFX is not available for aarch64-linux"
+          else
+            "sha256-/i+ch7BMAwMQ1C4e3shp9BHuQ67vVXfmIK1YKs7L24M=";
+      };
 
-    x86_64-darwin = {
-      zuluVersion = "23.28.85";
-      jdkVersion = "23.0.0";
-      hash =
-        if enableJavaFX then "sha256-1/YmLWA/men8jMjnhkZVMf2irf6Tc/5x7UECxqKJcL4="
-        else "sha256-rEr8M3KF9Z95gV8sHqi5lQD2RJjtssZx8Q8goy6danw=";
-    };
+      x86_64-darwin = {
+        zuluVersion = "23.28.85";
+        jdkVersion = "23.0.0";
+        hash =
+          if enableJavaFX then
+            "sha256-1/YmLWA/men8jMjnhkZVMf2irf6Tc/5x7UECxqKJcL4="
+          else
+            "sha256-rEr8M3KF9Z95gV8sHqi5lQD2RJjtssZx8Q8goy6danw=";
+      };
 
-    aarch64-darwin = {
-      zuluVersion = "23.28.85";
-      jdkVersion = "23.0.0";
-      hash =
-        if enableJavaFX then "sha256-TumPJoHmvklMlcpF4PFY/Arcdc5fkX5z0xeIuNFxluQ="
-        else "sha256-gFvfJL0RQgIOATLTMdfa+fStUCrdHYC3rxy0j5eNVDc=";
+      aarch64-darwin = {
+        zuluVersion = "23.28.85";
+        jdkVersion = "23.0.0";
+        hash =
+          if enableJavaFX then
+            "sha256-TumPJoHmvklMlcpF4PFY/Arcdc5fkX5z0xeIuNFxluQ="
+          else
+            "sha256-gFvfJL0RQgIOATLTMdfa+fStUCrdHYC3rxy0j5eNVDc=";
+      };
     };
-  };
-} // builtins.removeAttrs args [ "callPackage" ])
+  }
+  // builtins.removeAttrs args [ "callPackage" ]
+)
