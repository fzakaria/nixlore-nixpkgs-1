From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] tomcat: add passthru.updateScript
Date: Sun, 14 Jul 2024 13:22:26 +0000
Message-ID: <327105.patch.8c1f535d375e@nixpkgs.nixlore.dev>
In-Reply-To: <327105@nixpkgs.nixlore.dev>
References: <327105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327105/commits/8c1f535d375efa70a6957b94e9a69fc1911fccfa
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/tomcat/default.nix | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/http/tomcat/default.nix b/pkgs/servers/http/tomcat/default.nix
index ba9d88164dfe..9e9966643ce0 100644
--- a/pkgs/servers/http/tomcat/default.nix
+++ b/pkgs/servers/http/tomcat/default.nix
@@ -1,4 +1,4 @@
-{ stdenvNoCC, lib, fetchurl, nixosTests, testers, jre }:
+{ stdenvNoCC, lib, fetchurl, nixosTests, testers, jre, gitUpdater }:
 
 let
   common = { version, hash }: stdenvNoCC.mkDerivation (finalAttrs: {
@@ -19,11 +19,18 @@ let
         mv $out/webapps $webapps/
       '';
 
-    passthru.tests = {
-      inherit (nixosTests) tomcat;
-      version = testers.testVersion {
-        package = finalAttrs.finalPackage;
-        command = "JAVA_HOME=${jre} ${finalAttrs.finalPackage}/bin/version.sh";
+    passthru = {
+      updateScript = gitUpdater {
+        url = "https://github.com/apache/tomcat.git";
+        allowedVersions = "^${lib.versions.major version}\\.";
+        ignoredVersions = "-M.*";
+      };
+      tests = {
+        inherit (nixosTests) tomcat;
+        version = testers.testVersion {
+          package = finalAttrs.finalPackage;
+          command = "JAVA_HOME=${jre} ${finalAttrs.finalPackage}/bin/version.sh";
+        };
       };
     };
 
