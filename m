From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildNpmPackage: pass nativeBuildInputs to npmDeps (for patch phase)
Date: Thu, 20 Feb 2025 15:45:57 +0000
Message-ID: <383683.patch.c151f857475c@nixpkgs.nixlore.dev>
In-Reply-To: <383683@nixpkgs.nixlore.dev>
References: <383683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383683/commits/c151f857475ce11758565e48347a5fefefea1405
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/node/build-npm-package/default.nix | 1 +
 pkgs/build-support/node/fetch-npm-deps/default.nix    | 3 ++-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/node/build-npm-package/default.nix b/pkgs/build-support/node/build-npm-package/default.nix
index 747043e3d12a..9832e11ed923 100644
--- a/pkgs/build-support/node/build-npm-package/default.nix
+++ b/pkgs/build-support/node/build-npm-package/default.nix
@@ -63,6 +63,7 @@ lib.extendMkDerivation {
           patches
           postPatch
           patchFlags
+          nativeBuildInputs
           ;
         name = "${name}-npm-deps";
         hash = npmDepsHash;
diff --git a/pkgs/build-support/node/fetch-npm-deps/default.nix b/pkgs/build-support/node/fetch-npm-deps/default.nix
index 158ff08fae6c..89f2f5fb8efa 100644
--- a/pkgs/build-support/node/fetch-npm-deps/default.nix
+++ b/pkgs/build-support/node/fetch-npm-deps/default.nix
@@ -152,6 +152,7 @@
     , hash ? ""
     , forceGitDeps ? false
     , forceEmptyCache ? false
+    , nativeBuildInputs ? [ ]
     , ...
     } @ args:
     let
@@ -169,7 +170,7 @@
     stdenvNoCC.mkDerivation (args // {
       inherit name;
 
-      nativeBuildInputs = [ prefetch-npm-deps ];
+      nativeBuildInputs = nativeBuildInputs ++ [ prefetch-npm-deps ];
 
       buildPhase = ''
         runHook preBuild
