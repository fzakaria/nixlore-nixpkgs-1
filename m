From: "Harsh Shandilya" <me@msfjarvis.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] gradle: remove unused jdk11 argument
Date: Wed, 12 Feb 2025 16:06:19 +0000
Message-ID: <381494.patch.53ff8c673db7@nixpkgs.nixlore.dev>
In-Reply-To: <381494@nixpkgs.nixlore.dev>
References: <381494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381494/commits/53ff8c673db72221aeb455737c6a2e7b8d3fb9d3
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 779b6255fd6e477290b9bd3e3956bfe79d60d7a9)
---
 pkgs/development/tools/build-managers/gradle/default.nix | 1 -
 pkgs/top-level/all-packages.nix                          | 2 +-
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
index bf3b460da32d..b236b1ab91b3 100644
--- a/pkgs/development/tools/build-managers/gradle/default.nix
+++ b/pkgs/development/tools/build-managers/gradle/default.nix
@@ -1,5 +1,4 @@
 {
-  jdk11,
   jdk17,
   jdk21,
 }:
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 31bcf9ab10d9..eda2cdd6ceae 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8318,7 +8318,7 @@ with pkgs;
 
   gnumake = callPackage ../development/tools/build-managers/gnumake { };
   gradle-packages = import ../development/tools/build-managers/gradle {
-    inherit jdk11 jdk17 jdk21;
+    inherit jdk17 jdk21;
   };
   gradleGen = gradle-packages.gen;
   wrapGradle = callPackage gradle-packages.wrapGradle { };
