From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] fixup! opencv: replace `==` with `lib.systems.equals`
Date: Fri, 02 May 2025 13:26:46 +0000
Message-ID: <403629.patch.3ec16f4fcc6e@nixpkgs.nixlore.dev>
In-Reply-To: <403629@nixpkgs.nixlore.dev>
References: <403629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403629/commits/3ec16f4fcc6ef27e43bdb47fe9efc0777568e6d5
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/opencv/4.x.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
index 32a4e4a03384..478c74413d5d 100644
--- a/pkgs/development/libraries/opencv/4.x.nix
+++ b/pkgs/development/libraries/opencv/4.x.nix
@@ -103,7 +103,6 @@ let
     optionalString
     ;
   inherit (lib.trivial) flip;
-  sysEquals = lib.systems.equals;
 
   version = "4.11.0";
 
@@ -345,7 +344,7 @@ effectiveStdenv.mkDerivation {
       pythonPackages.python
     ]
     # FIXME: Do we actually want `equals`, or should we use `canExec`?
-    ++ optionals (sysEquals effectiveStdenv.buildPlatform effectiveStdenv.hostPlatform) [
+    ++ optionals (lib.systems.equals effectiveStdenv.buildPlatform effectiveStdenv.hostPlatform) [
       hdf5
     ]
     ++ optionals enableGtk2 [
@@ -456,8 +455,7 @@ effectiveStdenv.mkDerivation {
         pythonPackages.wheel
         pythonPackages.setuptools
       ]
-      # FIXME: Do we actually want `equals`, or should we use `canExec`?
-      ++ optionals (sysEquals effectiveStdenv.hostPlatform effectiveStdenv.buildPlatform) [
+      ++ optionals (effectiveStdenv.buildPlatform.canExec effectiveStdenv.hostPlatform) [
         pythonPackages.pythonImportsCheckHook
       ]
     )
