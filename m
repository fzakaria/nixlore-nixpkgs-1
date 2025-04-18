From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pkgsBolt: init
Date: Fri, 18 Apr 2025 05:15:23 +0000
Message-ID: <399656.patch.7eb0ba93dce7@nixpkgs.nixlore.dev>
In-Reply-To: <399656@nixpkgs.nixlore.dev>
References: <399656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399656/commits/7eb0ba93dce7a41903e65405d0e0f30b64e5bf4d
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-attrpaths-superset.nix |  1 +
 pkgs/top-level/release.nix                    |  4 ++++
 pkgs/top-level/stage.nix                      | 14 ++++++++++++++
 3 files changed, 19 insertions(+)

diff --git a/pkgs/top-level/release-attrpaths-superset.nix b/pkgs/top-level/release-attrpaths-superset.nix
index 09cdc734c78d..b013a3f7bea9 100644
--- a/pkgs/top-level/release-attrpaths-superset.nix
+++ b/pkgs/top-level/release-attrpaths-superset.nix
@@ -57,6 +57,7 @@ let
     pkgsx86_64Darwin = true;
     pkgsi686Linux = true;
     pkgsLinux = true;
+    pkgsLTO = true;
     pkgsExtraHardening = true;
   };
 
diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index daa687f8ed9d..d0022c73be16 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -398,6 +398,10 @@ let
           "x86_64-linux"
           "aarch64-linux"
         ];
+        pkgsLTO.stdenv = [
+          "x86_64-linux"
+          "aarch64-linux"
+        ];
 
         tests = packagePlatforms pkgs.tests;
 
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index d953741b4579..503c1d187822 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -410,6 +410,20 @@ let
       };
     });
 
+    pkgsLTO = nixpkgsFun {
+      overlays = [
+        (self': super': {
+          pkgsLTO = super';
+        })
+      ] ++ overlays;
+      # Bootstrap a cross stdenv with LTO.
+      # This is currently not possible when compiling natively,
+      # so we don't need to check hostPlatform != buildPlatform.
+      crossSystem = stdenv.hostPlatform // {
+        useLTO = true;
+      };
+    };
+
     pkgsExtraHardening = nixpkgsFun {
       overlays = [
         (
