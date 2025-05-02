From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] opencv: replace `==` with `lib.systems.equals`
Date: Fri, 02 May 2025 13:26:43 +0000
Message-ID: <403629.patch.781c4986dd5a@nixpkgs.nixlore.dev>
In-Reply-To: <403629@nixpkgs.nixlore.dev>
References: <403629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403629/commits/781c4986dd5a679834d9d457984354b909a28da8
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/opencv/4.x.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
index 67658bb843a0..91143dfb9a35 100644
--- a/pkgs/development/libraries/opencv/4.x.nix
+++ b/pkgs/development/libraries/opencv/4.x.nix
@@ -103,6 +103,7 @@ let
     optionalString
     ;
   inherit (lib.trivial) flip;
+  sysEquals = lib.systems.equals;
 
   version = "4.11.0";
 
@@ -343,7 +344,8 @@ effectiveStdenv.mkDerivation {
     ++ optionals enablePython [
       pythonPackages.python
     ]
-    ++ optionals (effectiveStdenv.buildPlatform == effectiveStdenv.hostPlatform) [
+    # FIXME: Do we actually want `equals`, or should we use `canExec`?
+    ++ optionals (sysEquals effectiveStdenv.buildPlatform effectiveStdenv.hostPlatform) [
       hdf5
     ]
     ++ optionals enableGtk2 [
@@ -454,7 +456,8 @@ effectiveStdenv.mkDerivation {
         pythonPackages.wheel
         pythonPackages.setuptools
       ]
-      ++ optionals (effectiveStdenv.hostPlatform == effectiveStdenv.buildPlatform) [
+      # FIXME: Do we actually want `equals`, or should we use `canExec`?
+      ++ optionals (sysEquals effectiveStdenv.hostPlatform effectiveStdenv.buildPlatform) [
         pythonPackages.pythonImportsCheckHook
       ]
     )
