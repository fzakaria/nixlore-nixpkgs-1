From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] semeru,temurin: also fix meta similar to jdk
Date: Thu, 13 Mar 2025 19:50:15 +0000
Message-ID: <389625.patch.d1ad3425f977@nixpkgs.nixlore.dev>
In-Reply-To: <389625@nixpkgs.nixlore.dev>
References: <389625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389625/commits/d1ad3425f977eb41063055a34d44803ed1c958ff
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/java-packages.nix | 31 ++++++++++---------------------
 1 file changed, 10 insertions(+), 21 deletions(-)

diff --git a/pkgs/top-level/java-packages.nix b/pkgs/top-level/java-packages.nix
index 989b880b71ca..a2124af1270b 100644
--- a/pkgs/top-level/java-packages.nix
+++ b/pkgs/top-level/java-packages.nix
@@ -27,15 +27,6 @@ with pkgs;
       mkOpenjdk =
         featureVersion:
         let
-          # merge meta.platforms of both packages so that dependent packages and hydra build them
-          mergeMetaPlatforms =
-            jdk: other:
-            jdk
-            // {
-              meta = jdk.meta // {
-                platforms = lib.unique (jdk.meta.platforms ++ other.meta.platforms);
-              };
-            };
           openjdkLinux =
             (callPackage ../development/compilers/openjdk/generic.nix { inherit featureVersion; })
             // {
@@ -65,21 +56,19 @@ with pkgs;
       openjdk17-bootstrap = temurin-bin.jdk-17;
 
       temurin-bin = recurseIntoAttrs (
-        callPackage (
-          if stdenv.hostPlatform.isLinux then
-            ../development/compilers/temurin-bin/jdk-linux.nix
-          else
-            ../development/compilers/temurin-bin/jdk-darwin.nix
-        ) { }
+        let
+          temurinLinux = callPackage ../development/compilers/temurin-bin/jdk-linux.nix { };
+          temurinDarwin = callPackage ../development/compilers/temurin-bin/jdk-darwin.nix { };
+        in
+        lib.mapAttrs (name: drv: mkLinuxDarwin drv temurinDarwin.${name}) temurinLinux
       );
 
       semeru-bin = recurseIntoAttrs (
-        callPackage (
-          if stdenv.hostPlatform.isLinux then
-            ../development/compilers/semeru-bin/jdk-linux.nix
-          else
-            ../development/compilers/semeru-bin/jdk-darwin.nix
-        ) { }
+        let
+          semeruLinux = callPackage ../development/compilers/semeru-bin/jdk-linux.nix { };
+          semeruDarwin = callPackage ../development/compilers/semeru-bin/jdk-darwin.nix { };
+        in
+        lib.mapAttrs (name: drv: mkLinuxDarwin drv semeruDarwin.${name}) semeruLinux
       );
     };
 }
