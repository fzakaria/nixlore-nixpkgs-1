From: "Adrian Grucza" <adrian.grucza@iress.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Move override to pkgs/by-name/so/sonar-scanner-cli
Date: Wed, 21 May 2025 12:17:05 +0000
Message-ID: <409394.patch.9bf324ca4120@nixpkgs.nixlore.dev>
In-Reply-To: <409394@nixpkgs.nixlore.dev>
References: <409394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409394/commits/9bf324ca4120713f401e7aaef5cf82e127d85de5
X-GitHub-Login: apgrucza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sonar-scanner-cli/minimal.nix | 22 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               | 16 +-------------
 2 files changed, 23 insertions(+), 15 deletions(-)
 create mode 100644 pkgs/by-name/so/sonar-scanner-cli/minimal.nix

diff --git a/pkgs/by-name/so/sonar-scanner-cli/minimal.nix b/pkgs/by-name/so/sonar-scanner-cli/minimal.nix
new file mode 100644
index 000000000000..5b31c0da9048
--- /dev/null
+++ b/pkgs/by-name/so/sonar-scanner-cli/minimal.nix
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ebe7fd565fe1..65ad4b33b560 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1164,21 +1164,7 @@ with pkgs;
     jdk = jdk8;
   };
 
-  sonar-scanner-cli-minimal = sonar-scanner-cli.override {
-    jre = jre_minimal.override {
-      jdk = jdk_headless;
-      modules = [
-        "java.base"
-        "java.logging"
-        "java.naming"
-        "java.sql"
-        "java.xml"
-        "jdk.crypto.ec"
-        "jdk.jdwp.agent"
-        "jdk.unsupported"
-      ];
-    };
-  };
+  sonar-scanner-cli-minimal = callPackage ../by-name/so/sonar-scanner-cli/minimal.nix { };
 
   supermin = callPackage ../tools/virtualization/supermin {
     ocamlPackages = ocaml-ng.ocamlPackages_4_14;
