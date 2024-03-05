From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] blender: inline single-use vars when defining withPackages
Date: Tue, 05 Mar 2024 14:22:57 +0000
Message-ID: <293514.patch.3369061e8e51@nixpkgs.nixlore.dev>
In-Reply-To: <293514@nixpkgs.nixlore.dev>
References: <293514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293514/commits/3369061e8e51db3dec29ff132d35c5fbf3b44614
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/blender/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
index c468341df51e..fb62ac711450 100644
--- a/pkgs/applications/misc/blender/default.nix
+++ b/pkgs/applications/misc/blender/default.nix
@@ -85,8 +85,6 @@ let
   pythonPackages = python310Packages;
   inherit (pythonPackages) python;
 
-  buildEnv = callPackage ./wrapper.nix { };
-
   libdecor' = libdecor.overrideAttrs (old: {
     # Blender uses private APIs, need to patch to expose them
     patches = (old.patches or [ ]) ++ [ ./libdecor.patch ];
@@ -323,12 +321,9 @@ stdenv.mkDerivation (finalAttrs: {
 
     withPackages =
       f:
-      let
-        packages = f pythonPackages;
-      in
-      buildEnv.override {
+      (callPackage ./wrapper.nix { }).override {
         blender = finalAttrs.finalPackage;
-        extraModules = packages;
+        extraModules = (f pythonPackages);
       };
 
     tests = {
