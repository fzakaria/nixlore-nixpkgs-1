From: "Adrian Grucza" <adrian.grucza@iress.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Move package to sonar-scanner-cli-minimal/package.nix
Date: Wed, 21 May 2025 12:17:06 +0000
Message-ID: <409394.patch.cbb1618779b9@nixpkgs.nixlore.dev>
In-Reply-To: <409394@nixpkgs.nixlore.dev>
References: <409394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409394/commits/cbb1618779b9e3a5d9a9c7a67794b86d9eb8423a
X-GitHub-Login: apgrucza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../so/sonar-scanner-cli-minimal/package.nix  | 22 +++++++++++++++++++
 pkgs/by-name/so/sonar-scanner-cli/minimal.nix | 22 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 22 insertions(+), 24 deletions(-)
 create mode 100644 pkgs/by-name/so/sonar-scanner-cli-minimal/package.nix
 delete mode 100644 pkgs/by-name/so/sonar-scanner-cli/minimal.nix

diff --git a/pkgs/by-name/so/sonar-scanner-cli-minimal/package.nix b/pkgs/by-name/so/sonar-scanner-cli-minimal/package.nix
new file mode 100644
index 000000000000..5b31c0da9048
--- /dev/null
+++ b/pkgs/by-name/so/sonar-scanner-cli-minimal/package.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  sonar-scanner-cli,
+  jre_minimal,
+  jdk_headless,
+}:
+
+sonar-scanner-cli.override {
+  jre = jre_minimal.override {
+    jdk = jdk_headless;
+    modules = [
+      "java.base"
+      "java.logging"
+      "java.naming"
+      "java.sql"
+      "java.xml"
+      "jdk.crypto.ec"
+      "jdk.jdwp.agent"
+      "jdk.unsupported"
+    ];
+  };
+}
diff --git a/pkgs/by-name/so/sonar-scanner-cli/minimal.nix b/pkgs/by-name/so/sonar-scanner-cli/minimal.nix
deleted file mode 100644
index 5b31c0da9048..000000000000
--- a/pkgs/by-name/so/sonar-scanner-cli/minimal.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{
-  lib,
-  sonar-scanner-cli,
-  jre_minimal,
-  jdk_headless,
-}:
-
-sonar-scanner-cli.override {
-  jre = jre_minimal.override {
-    jdk = jdk_headless;
-    modules = [
-      "java.base"
-      "java.logging"
-      "java.naming"
-      "java.sql"
-      "java.xml"
-      "jdk.crypto.ec"
-      "jdk.jdwp.agent"
-      "jdk.unsupported"
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 65ad4b33b560..d8ed42c1930a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1164,8 +1164,6 @@ with pkgs;
     jdk = jdk8;
   };
 
-  sonar-scanner-cli-minimal = callPackage ../by-name/so/sonar-scanner-cli/minimal.nix { };
-
   supermin = callPackage ../tools/virtualization/supermin {
     ocamlPackages = ocaml-ng.ocamlPackages_4_14;
   };
