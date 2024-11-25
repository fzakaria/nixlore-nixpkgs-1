From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixVersions.git: 2.25.0pre20241101_2e5759e3 -> 2.26pre
Date: Mon, 25 Nov 2024 15:57:30 +0000
Message-ID: <359030.patch.9e859987e7fd@nixpkgs.nixlore.dev>
In-Reply-To: <359030@nixpkgs.nixlore.dev>
References: <359030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359030/commits/9e859987e7fd93a30cf13131cfc2170bf09f3f60
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix      | 12 ++----------
 pkgs/tools/package-management/nix/git/default.nix  | 14 +++++++-------
 .../nix/git/packaging/components.nix               |  2 +-
 .../nix/git/src/libutil-tests/package.nix          |  3 ++-
 4 files changed, 12 insertions(+), 19 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 01166faa7a74..c3bdc399f160 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -225,16 +225,8 @@ in lib.makeExtensible (self: ({
     inherit libgit2-thin-packfile;
   };
 
-  git = common rec {
-    version = "2.25.0";
-    suffix = "pre20241101_${lib.substring 0 8 src.rev}";
-    src = fetchFromGitHub {
-      owner = "NixOS";
-      repo = "nix";
-      rev = "2e5759e3778c460efc5f7cfc4cb0b84827b5ffbe";
-      hash = "sha256-E1Sp0JHtbD1CaGO3UbBH6QajCtOGqcrVfPSKL0n63yo=";
-    };
-    self_attribute_name = "git";
+  git = callPackage ./git/default.nix {
+    inherit libgit2-thin-packfile;
   };
 
   latest = self.nix_2_25;
diff --git a/pkgs/tools/package-management/nix/git/default.nix b/pkgs/tools/package-management/nix/git/default.nix
index fef9549c968b..fec4f1b849d9 100644
--- a/pkgs/tools/package-management/nix/git/default.nix
+++ b/pkgs/tools/package-management/nix/git/default.nix
@@ -2,15 +2,15 @@
   libgit2-thin-packfile,
   ... }:
 let
-  officialRelease = true;
+  officialRelease = false;
   sourceArgs = builtins.fromJSON (builtins.readFile ./source.json);
-  src = fetchFromGitHub sourceArgs;
+  src = fetchFromGitHub sourceArgs // {
+    shortRev = lib.strings.substring 0 7 sourceArgs.rev;
+  };
 
   version =
-    let
-      shortRev = lib.strings.substring 0 7 sourceArgs.rev;
-      baseVersion = lib.strings.trim (builtins.readFile ./.version);
-    in "${baseVersion}pre-${shortRev}";
+    let baseVersion = lib.strings.trim (builtins.readFile ./.version);
+    in "${baseVersion}pre-${src.shortRev}";
 
   # A new scope, so that we can use `callPackage` to inject our own interdependencies
   # without "polluting" the top level "`pkgs`" attrset.
@@ -25,7 +25,7 @@ let
       {
         otherSplices = generateSplicesForMkScope "nixComponents";
         f = import ./packaging/components.nix {
-          inherit lib officialRelease src version;
+          inherit lib officialRelease src;
         };
       };
 
diff --git a/pkgs/tools/package-management/nix/git/packaging/components.nix b/pkgs/tools/package-management/nix/git/packaging/components.nix
index e1f661be8fbc..bd9d5687a71c 100644
--- a/pkgs/tools/package-management/nix/git/packaging/components.nix
+++ b/pkgs/tools/package-management/nix/git/packaging/components.nix
@@ -54,7 +54,7 @@ in
 
   nix-cli = callPackage ../src/nix/package.nix { version = fineVersion; };
 
-  nix-functional-tests = callPackage ../src/nix-functional-tests/package.nix { version = fineVersion; };
+  nix-functional-tests = callPackage ../tests/functional/package.nix { version = fineVersion; };
 
   nix-manual = callPackage ../doc/manual/package.nix { version = fineVersion; };
   nix-internal-api-docs = callPackage ../src/internal-api-docs/package.nix { version = fineVersion; };
diff --git a/pkgs/tools/package-management/nix/git/src/libutil-tests/package.nix b/pkgs/tools/package-management/nix/git/src/libutil-tests/package.nix
index b099037eee3c..336090709e8f 100644
--- a/pkgs/tools/package-management/nix/git/src/libutil-tests/package.nix
+++ b/pkgs/tools/package-management/nix/git/src/libutil-tests/package.nix
@@ -14,6 +14,7 @@
 # Configuration Options
 
 , version
+, resolvePath
 }:
 
 let
@@ -67,7 +68,7 @@ mkMesonExecutable (finalAttrs: {
         export HOME="$PWD/home-dir"
         mkdir -p "$HOME"
       '' + ''
-        export _NIX_TEST_UNIT_DATA=${./data}
+        export _NIX_TEST_UNIT_DATA=${resolvePath ./data}
         ${stdenv.hostPlatform.emulator buildPackages} ${lib.getExe finalAttrs.finalPackage}
         touch $out
       '');
