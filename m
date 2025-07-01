From: "Sean Gilligan" <sean@msgilligan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zulu25: init at 25.0.0-beta.34
Date: Tue, 01 Jul 2025 02:52:18 +0000
Message-ID: <421377.patch.7081ee3b78fd@nixpkgs.nixlore.dev>
In-Reply-To: <421377@nixpkgs.nixlore.dev>
References: <421377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421377/commits/7081ee3b78fde36a55b33d9bcda3b9175e030ded
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add zulu25, currently the latest EA version seen using the API at:
https://api.azul.com/metadata/v1/zulu/packages is 25.0.0-beta.34

JavaFX version is not available yet.
---
 pkgs/development/compilers/zulu/25.nix     | 58 ++++++++++++++++++++++
 pkgs/development/compilers/zulu/common.nix |  9 +++-
 pkgs/top-level/all-packages.nix            |  1 +
 3 files changed, 67 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/compilers/zulu/25.nix

diff --git a/pkgs/development/compilers/zulu/25.nix b/pkgs/development/compilers/zulu/25.nix
new file mode 100644
index 000000000000..7d73af125f09
--- /dev/null
+++ b/pkgs/development/compilers/zulu/25.nix
@@ -0,0 +1,58 @@
+{
+  callPackage,
+  enableJavaFX ? false,
+  ...
+}@args:
+
+let
+  # For Zulu 25-EA, FX and non-FX versions can differ (but are currently the same)
+  zuluVersion = if enableJavaFX then "25.0.47" else "25.0.47";
+in
+callPackage ./common.nix (
+  {
+    # Details from https://www.azul.com/downloads/?version=java-24&package=jdk
+    # Note that the latest build may differ by platform
+    dists = {
+      x86_64-linux = {
+        inherit zuluVersion;
+        jdkVersion = "25.0.0-beta.34";
+        hash =
+          if enableJavaFX then
+            throw "JavaFX not currently available in 25(EA)"
+          else
+            "sha256-sRwmddaZfT/L7y1CBwiuTx3cl/9CRsEqOKTJ+NA1rR4=";
+      };
+
+      aarch64-linux = {
+        inherit zuluVersion;
+        jdkVersion = "25.0.0-beta.34";
+        hash =
+          if enableJavaFX then
+            throw "JavaFX not currently available in 25(EA)"
+          else
+            "sha256-qPZd3Kmt/bEqauSWhP56c35kdDRapMclYQ5G0G6qe7k=";
+      };
+
+      x86_64-darwin = {
+        inherit zuluVersion;
+        jdkVersion = "25.0.0-beta.34";
+        hash =
+          if enableJavaFX then
+            throw "JavaFX not currently available in 25(EA)"
+          else
+            "sha256-6gZ1BEzMe96qIlGvRBgQVRJsrr1txXciwLk952PRYEs=";
+      };
+
+      aarch64-darwin = {
+        inherit zuluVersion;
+        jdkVersion = "25.0.0-beta.34";
+        hash =
+          if enableJavaFX then
+            throw "JavaFX not currently available in 25(EA)"
+          else
+            "sha256-7XjZfOsa50dPHFEXu4Dfr2r6M1YaCU3ffNR3NscpEnk=";
+      };
+    };
+  }
+  // builtins.removeAttrs args [ "callPackage" ]
+)
diff --git a/pkgs/development/compilers/zulu/common.nix b/pkgs/development/compilers/zulu/common.nix
index c5e99ae91acc..c18cbecb806a 100644
--- a/pkgs/development/compilers/zulu/common.nix
+++ b/pkgs/development/compilers/zulu/common.nix
@@ -5,6 +5,7 @@
   setJavaClassPath,
   testers,
   enableJavaFX ? false,
+  earlyAccess ? false,
   dists,
   # minimum dependencies
   unzip,
@@ -68,7 +69,13 @@ let
     hash = "sha256-gCGii4ysQbRPFCH9IQoKCCL8r4jWLS5wo1sv9iioZ1o=";
   };
 
-  javaPackage = if enableJavaFX then "ca-fx-jdk" else "ca-jdk";
+  javaPackage =
+    if enableJavaFX then
+      "ca-fx-jdk"
+    else if earlyAccess then
+      "beta-jdk"
+    else
+      "ca-jdk";
 
   isJdk8 = lib.versions.major dist.jdkVersion == "8";
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a866b05ad036..3d02eb674c3b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5812,6 +5812,7 @@ with pkgs;
   zulu21 = callPackage ../development/compilers/zulu/21.nix { };
   zulu23 = callPackage ../development/compilers/zulu/23.nix { };
   zulu24 = callPackage ../development/compilers/zulu/24.nix { };
+  zulu25 = callPackage ../development/compilers/zulu/25.nix { earlyAccess = true; };
   zulu = zulu21;
 
   ### DEVELOPMENT / INTERPRETERS
