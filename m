From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/48] substituteAll: fix with structuredAttrs
Date: Fri, 27 Oct 2023 11:34:00 +0000
Message-ID: <263773.patch.1bc26c267ea4@nixpkgs.nixlore.dev>
In-Reply-To: <263773@nixpkgs.nixlore.dev>
References: <263773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263773/commits/1bc26c267ea4b5f325b1e5fe670593b2b5418818
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/substitute/substitute-all.nix | 5 +++--
 pkgs/build-support/substitute/substitute-all.sh  | 2 ++
 pkgs/build-support/trivial-builders/default.nix  | 7 ++-----
 3 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/build-support/substitute/substitute-all.nix b/pkgs/build-support/substitute/substitute-all.nix
index 57b160bbe901..620f025db3ea 100644
--- a/pkgs/build-support/substitute/substitute-all.nix
+++ b/pkgs/build-support/substitute/substitute-all.nix
@@ -3,10 +3,11 @@
 args:
 
 # see the substituteAll in the nixpkgs documentation for usage and constaints
-stdenvNoCC.mkDerivation ({
+stdenvNoCC.mkDerivation {
   name = if args ? name then args.name else baseNameOf (toString args.src);
   builder = ./substitute-all.sh;
   inherit (args) src;
   preferLocalBuild = true;
   allowSubstitutes = false;
-} // args)
+  env = removeAttrs args ["name" "src"];
+}
diff --git a/pkgs/build-support/substitute/substitute-all.sh b/pkgs/build-support/substitute/substitute-all.sh
index ec220481fcc0..33a5773c3343 100644
--- a/pkgs/build-support/substitute/substitute-all.sh
+++ b/pkgs/build-support/substitute/substitute-all.sh
@@ -1,3 +1,5 @@
+if [ -e "$NIX_ATTRS_SH_FILE" ]; then . "$NIX_ATTRS_SH_FILE"; elif [ -f .attrs.sh ]; then . .attrs.sh; fi
+
 source $stdenv/setup
 
 eval "$preInstall"
diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index f7adfad455bd..80e40fc7884b 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -646,11 +646,7 @@ rec {
     }:
     script:
     runCommand name
-      (substitutions // {
-        # TODO(@Artturin:) substitutions should be inside the env attrset
-        # but users are likely passing non-substitution arguments through substitutions
-        # turn off __structuredAttrs to unbreak substituteAll
-        __structuredAttrs = false;
+      ({
         inherit meta;
         inherit depsTargetTargetPropagated;
         propagatedBuildInputs =
@@ -659,6 +655,7 @@ rec {
             (lib.warnIf (deps != [ ]) "'deps' argument to makeSetupHook is deprecated and will be removed in release 23.11., Please use propagatedBuildInputs instead. content of deps: ${toString deps}"
               propagatedBuildInputs ++ (if lib.isList deps then deps else [ deps ]));
         strictDeps = true;
+        env = substitutions;
         # TODO 2023-01, no backport: simplify to inherit passthru;
         passthru = passthru
           // optionalAttrs (substitutions?passthru)
