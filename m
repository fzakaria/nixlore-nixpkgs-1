From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/32] pub2nix.readPubspecLock: Add `packagePath` convenience attribute
Date: Wed, 25 Oct 2023 13:49:34 +0000
Message-ID: <263345.patch.bea71b1fe3d1@nixpkgs.nixlore.dev>
In-Reply-To: <263345@nixpkgs.nixlore.dev>
References: <263345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263345/commits/bea71b1fe3d1dce1ebb5f772bc2e8736478aa27c
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/dart/pub2nix/pubspec-lock.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/dart/pub2nix/pubspec-lock.nix b/pkgs/build-support/dart/pub2nix/pubspec-lock.nix
index 78d35fd27134..0f80fa8f857f 100644
--- a/pkgs/build-support/dart/pub2nix/pubspec-lock.nix
+++ b/pkgs/build-support/dart/pub2nix/pubspec-lock.nix
@@ -74,13 +74,19 @@ let
   mkSdkDependencySource = name: details:
     (sdkSourceBuilders.${details.description} or (throw "No SDK source builder has been given for ${details.description}!")) name;
 
+  addDependencySourceUtils = dependencySource: dependencySource.overrideAttrs ({ passthru, ... }: {
+    passthru = passthru // {
+      packagePath = dependencySource + "/${dependencySource.packageRoot}";
+    };
+  });
+
   dependencySources = lib.filterAttrs (name: src: src != null) (builtins.mapAttrs
-    (name: details: ({
+    (name: details: addDependencySourceUtils (({
       "hosted" = mkHostedDependencySource;
       "git" = mkGitDependencySource;
       "path" = mkPathDependencySource;
       "sdk" = mkSdkDependencySource;
-    }.${details.source} name) details)
+    }.${details.source} name) details))
     pubspecLock.packages);
 in
 {
