From: "Adrian Grucza" <adrian.grucza@iress.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Remove redundant parentheses
Date: Wed, 21 May 2025 12:17:04 +0000
Message-ID: <409394.patch.245dd1ef6ca3@nixpkgs.nixlore.dev>
In-Reply-To: <409394@nixpkgs.nixlore.dev>
References: <409394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409394/commits/245dd1ef6ca3ee4f46fbd4d09315a72962b8949e
X-GitHub-Login: apgrucza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 32 +++++++++++++++-----------------
 1 file changed, 15 insertions(+), 17 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c4447e887561..ebe7fd565fe1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1164,23 +1164,21 @@ with pkgs;
     jdk = jdk8;
   };
 
-  sonar-scanner-cli-minimal = (
-    sonar-scanner-cli.override {
-      jre = jre_minimal.override {
-        jdk = jdk_headless;
-        modules = [
-          "java.base"
-          "java.logging"
-          "java.naming"
-          "java.sql"
-          "java.xml"
-          "jdk.crypto.ec"
-          "jdk.jdwp.agent"
-          "jdk.unsupported"
-        ];
-      };
-    }
-  );
+  sonar-scanner-cli-minimal = sonar-scanner-cli.override {
+    jre = jre_minimal.override {
+      jdk = jdk_headless;
+      modules = [
+        "java.base"
+        "java.logging"
+        "java.naming"
+        "java.sql"
+        "java.xml"
+        "jdk.crypto.ec"
+        "jdk.jdwp.agent"
+        "jdk.unsupported"
+      ];
+    };
+  };
 
   supermin = callPackage ../tools/virtualization/supermin {
     ocamlPackages = ocaml-ng.ocamlPackages_4_14;
