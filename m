From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] nixpkgs-openjdk-updater.openjdkSource: enforce `source.json` schema
Date: Thu, 24 Oct 2024 21:06:26 +0000
Message-ID: <351025.patch.1b0dadd10238@nixpkgs.nixlore.dev>
In-Reply-To: <351025@nixpkgs.nixlore.dev>
References: <351025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351025/commits/1b0dadd10238de0c60ed27d36cd500b8210111f2
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ni/nixpkgs-openjdk-updater/package.nix       | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ni/nixpkgs-openjdk-updater/package.nix b/pkgs/by-name/ni/nixpkgs-openjdk-updater/package.nix
index 124a1fced4c6..e23d573d9641 100644
--- a/pkgs/by-name/ni/nixpkgs-openjdk-updater/package.nix
+++ b/pkgs/by-name/ni/nixpkgs-openjdk-updater/package.nix
@@ -43,11 +43,17 @@ python3Packages.buildPythonApplication {
       featureVersionPrefix,
     }:
     let
-      # TODO: Tighten up after update scripts are run.
-      src = fetchFromGitHub (lib.importJSON sourceFile);
+      sourceInfo = lib.importJSON sourceFile;
     in
     {
-      inherit src;
+      src = fetchFromGitHub {
+        inherit (sourceInfo)
+          owner
+          repo
+          rev
+          hash
+          ;
+      };
 
       updateScript = {
         command = [
@@ -57,10 +63,10 @@ python3Packages.buildPythonApplication {
           sourceFile
 
           "--owner"
-          src.owner
+          sourceInfo.owner
 
           "--repo"
-          src.repo
+          sourceInfo.repo
 
           "--feature-version-prefix"
           featureVersionPrefix
