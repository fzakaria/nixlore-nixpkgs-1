From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] java: add {jre21, jre17, jre11}
Date: Thu, 03 Jul 2025 19:33:05 +0000
Message-ID: <422184.patch.91d62f7dfdd9@nixpkgs.nixlore.dev>
In-Reply-To: <422184@nixpkgs.nixlore.dev>
References: <422184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422184/commits/91d62f7dfdd9b9e6207fd50cb9fb23fa9c8aa37e
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 42 +++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8e392aaab28b..5bd3751dc509 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5632,17 +5632,59 @@ with pkgs;
   openjdk11_headless = javaPackages.compiler.openjdk11.headless;
   jdk11 = openjdk11;
   jdk11_headless = openjdk11_headless;
+  jre11 = callPackage ../development/compilers/openjdk/jre.nix {
+    jdk = jdk11;
+    jdkOnBuild = jdk11;
+    modules = [
+      "java.se"
+      "jdk.charsets"
+      "jdk.localedata"
+      "jdk.crypto.ec"
+      "jdk.crypto.cryptoki"
+      "jdk.security.auth"
+      "jdk.unsupported"
+      "jdk.zipfs"
+    ];
+  };
 
   openjdk17-bootstrap = javaPackages.compiler.openjdk17-bootstrap;
   openjdk17 = javaPackages.compiler.openjdk17;
   openjdk17_headless = javaPackages.compiler.openjdk17.headless;
   jdk17 = openjdk17;
   jdk17_headless = openjdk17_headless;
+  jre17 = callPackage ../development/compilers/openjdk/jre.nix {
+    jdk = jdk17;
+    jdkOnBuild = jdk17;
+    modules = [
+      "java.se"
+      "jdk.charsets"
+      "jdk.localedata"
+      "jdk.crypto.ec"
+      "jdk.crypto.cryptoki"
+      "jdk.security.auth"
+      "jdk.unsupported"
+      "jdk.zipfs"
+    ];
+  };
 
   openjdk21 = javaPackages.compiler.openjdk21;
   openjdk21_headless = javaPackages.compiler.openjdk21.headless;
   jdk21 = openjdk21;
   jdk21_headless = openjdk21_headless;
+  jre21 = callPackage ../development/compilers/openjdk/jre.nix {
+    jdk = jdk21;
+    jdkOnBuild = jdk21;
+    modules = [
+      "java.se"
+      "jdk.charsets"
+      "jdk.localedata"
+      "jdk.crypto.ec"
+      "jdk.crypto.cryptoki"
+      "jdk.security.auth"
+      "jdk.unsupported"
+      "jdk.zipfs"
+    ];
+  };
 
   openjdk23 = javaPackages.compiler.openjdk23;
   openjdk23_headless = javaPackages.compiler.openjdk23.headless;
