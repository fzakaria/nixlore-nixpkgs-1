From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/32] pub2nix.readPubspecLock: Add package versions to passthru
Date: Wed, 25 Oct 2023 13:49:40 +0000
Message-ID: <263345.patch.18d9cd0c5046@nixpkgs.nixlore.dev>
In-Reply-To: <263345@nixpkgs.nixlore.dev>
References: <263345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263345/commits/18d9cd0c50461d03b213c2c97cfac04508f70dd2
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dart/pub2nix/pubspec-lock.nix              | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/build-support/dart/pub2nix/pubspec-lock.nix b/pkgs/build-support/dart/pub2nix/pubspec-lock.nix
index 0f80fa8f857f..3b9e50400264 100644
--- a/pkgs/build-support/dart/pub2nix/pubspec-lock.nix
+++ b/pkgs/build-support/dart/pub2nix/pubspec-lock.nix
@@ -74,19 +74,23 @@ let
   mkSdkDependencySource = name: details:
     (sdkSourceBuilders.${details.description} or (throw "No SDK source builder has been given for ${details.description}!")) name;
 
-  addDependencySourceUtils = dependencySource: dependencySource.overrideAttrs ({ passthru, ... }: {
+  addDependencySourceUtils = dependencySource: details: dependencySource.overrideAttrs ({ passthru, ... }: {
     passthru = passthru // {
+      inherit (details) version;
       packagePath = dependencySource + "/${dependencySource.packageRoot}";
     };
   });
 
   dependencySources = lib.filterAttrs (name: src: src != null) (builtins.mapAttrs
-    (name: details: addDependencySourceUtils (({
-      "hosted" = mkHostedDependencySource;
-      "git" = mkGitDependencySource;
-      "path" = mkPathDependencySource;
-      "sdk" = mkSdkDependencySource;
-    }.${details.source} name) details))
+    (name: details:
+      addDependencySourceUtils
+        (({
+          "hosted" = mkHostedDependencySource;
+          "git" = mkGitDependencySource;
+          "path" = mkPathDependencySource;
+          "sdk" = mkSdkDependencySource;
+        }.${details.source} name) details)
+        details)
     pubspecLock.packages);
 in
 {
