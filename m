From: "Sean Gilligan" <sean@msgilligan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] zulu: Fix passthru.tests
Date: Tue, 01 Jul 2025 23:32:28 +0000
Message-ID: <421637.patch.93cc932ee66d@nixpkgs.nixlore.dev>
In-Reply-To: <421637@nixpkgs.nixlore.dev>
References: <421637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421637/commits/93cc932ee66da799dabd036a5e957443ed6a8172
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Eliminate duplicate passthru definition by moving "tests.version"
* Only compare major version (because the ".0.0" can be truncated
* Special case major version 8 to "1.8" for the comparison
---
 pkgs/development/compilers/zulu/common.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/zulu/common.nix b/pkgs/development/compilers/zulu/common.nix
index 60b090c1f2f9..361c90dfbd68 100644
--- a/pkgs/development/compilers/zulu/common.nix
+++ b/pkgs/development/compilers/zulu/common.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   setJavaClassPath,
+  testers,
   enableJavaFX ? false,
   dists,
   # minimum dependencies
@@ -141,11 +142,6 @@ let
         fi
       '';
 
-  passthru.tests.version = testers.testVersion {
-    package = jdk;
-    command = "java -version";
-    version = ''openjdk version "${if lib.versions.major version == "23" then "23" else version}"'';
-  };
     preFixup =
       ''
         # Propagate the setJavaClassPath setup hook from the ${if isJdk8 then "JRE" else "JDK"} so that
@@ -188,6 +184,13 @@ let
       })
       // {
         home = jdk;
+        tests.version = testers.testVersion {
+          package = jdk;
+          command = "java -version";
+          version = ''openjdk version \""${
+            if lib.versions.major version == "8" then "1.8" else lib.versions.major version
+          }"'';
+        };
       }
       // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
         bundle = "${jdk}/Library/Java/JavaVirtualMachines/zulu-${lib.versions.major version}.jdk";
