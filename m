From: "Adrian Grucza" <adrian.grucza@iress.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Use jdk_headless and remove overrideAttrs
Date: Wed, 21 May 2025 12:17:03 +0000
Message-ID: <409394.patch.88953005d3cb@nixpkgs.nixlore.dev>
In-Reply-To: <409394@nixpkgs.nixlore.dev>
References: <409394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409394/commits/88953005d3cb9d6558d3bf027a0d270b4a4a3df5
X-GitHub-Login: apgrucza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 27c4b3fb079e..c4447e887561 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1164,10 +1164,10 @@ with pkgs;
     jdk = jdk8;
   };
 
-  sonar-scanner-cli-minimal =
-    (sonar-scanner-cli.override {
+  sonar-scanner-cli-minimal = (
+    sonar-scanner-cli.override {
       jre = jre_minimal.override {
-        jdk = jdk21_headless;
+        jdk = jdk_headless;
         modules = [
           "java.base"
           "java.logging"
@@ -1179,13 +1179,8 @@ with pkgs;
           "jdk.unsupported"
         ];
       };
-    }).overrideAttrs
-      (oldAttrs: {
-        name = "${oldAttrs.pname}-minimal-${oldAttrs.version}";
-        meta = oldAttrs.meta // {
-          description = "${oldAttrs.meta.description} (minimal JRE)";
-        };
-      });
+    }
+  );
 
   supermin = callPackage ../tools/virtualization/supermin {
     ocamlPackages = ocaml-ng.ocamlPackages_4_14;
