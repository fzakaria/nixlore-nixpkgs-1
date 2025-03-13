From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] jdk: combine meta.platforms of both packages to fix hydra builds for dependent packages
Date: Thu, 13 Mar 2025 19:50:13 +0000
Message-ID: <389625.patch.7ab2c04f181c@nixpkgs.nixlore.dev>
In-Reply-To: <389625@nixpkgs.nixlore.dev>
References: <389625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389625/commits/7ab2c04f181c8d62418fe605b42cf47d3b23f1fa
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/java-packages.nix | 27 +++++++++++++++++++++------
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/pkgs/top-level/java-packages.nix b/pkgs/top-level/java-packages.nix
index 0def6c5b74b1..3da6d851b27d 100644
--- a/pkgs/top-level/java-packages.nix
+++ b/pkgs/top-level/java-packages.nix
@@ -9,13 +9,28 @@ with pkgs;
     let
       mkOpenjdk =
         featureVersion: path-darwin:
+        let
+          # merge meta.platforms of both packages so that dependent packages and hydra build them
+          mergeMetaPlatforms =
+            jdk: other:
+            jdk
+            // {
+              meta = jdk.meta // {
+                platforms = lib.unique (jdk.meta.platforms ++ other.meta.platforms);
+              };
+            };
+          openjdkLinux = mkOpenjdkLinuxOnly featureVersion;
+          openjdkLinuxHeadless = openjdkLinux.override { headless = true; };
+          openjdkDarwin =
+            let
+              openjdk = callPackage path-darwin { };
+            in
+            openjdk // { headless = mergeMetaPlatforms openjdkDarwin openjdkLinuxHeadless; };
+        in
         if stdenv.hostPlatform.isLinux then
-          mkOpenjdkLinuxOnly featureVersion
+          (mergeMetaPlatforms openjdkLinux openjdkDarwin)
         else
-          let
-            openjdk = callPackage path-darwin { };
-          in
-          openjdk // { headless = openjdk; };
+          (mergeMetaPlatforms openjdkDarwin openjdkLinux);
 
       mkOpenjdkLinuxOnly =
         featureVersion:
@@ -25,7 +40,7 @@ with pkgs;
         assert stdenv.hostPlatform.isLinux;
         openjdk
         // {
-          headless = openjdk.override { headless = true; };
+          headless = mergeMetaPlatforms openjdkLinuxHeadless openjdkDarwin;
         };
 
     in
