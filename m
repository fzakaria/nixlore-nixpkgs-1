From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] llvmPackages_{12,13,14,15,16,17,18,19,20,git}.llvm: move pname
Date: Fri, 14 Mar 2025 17:16:09 +0000
Message-ID: <389873.patch.468bfe0f09c3@nixpkgs.nixlore.dev>
In-Reply-To: <389873@nixpkgs.nixlore.dev>
References: <389873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389873/commits/468bfe0f09c3fc60d3feb5c90395f84327c8403b
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/common/llvm/default.nix        | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
index b903a29361eb..2ce3c7a4c744 100644
--- a/pkgs/development/compilers/llvm/common/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/common/llvm/default.nix
@@ -76,28 +76,29 @@ let
     in pkgsBuildBuild.targetPackages.python3.withPackages checkDeps
   else python3;
 in {
-  inherit pname version;
+  pname = "llvm";
+  inherit version;
 
   pname = "llvm";
 
   # TODO: simplify versionAtLeast condition for cmake and third-party via rebuild
-  src' = if monorepoSrc != null then
-    runCommand "${pname}-src-${version}" { inherit (monorepoSrc) passthru; } (''
+  src = if monorepoSrc != null then
+    runCommand "llvm-src-${version}" { inherit (monorepoSrc) passthru; } (''
       mkdir -p "$out"
     '' + lib.optionalString (lib.versionAtLeast release_version "14") ''
       cp -r ${monorepoSrc}/cmake "$out"
     '' + ''
-      cp -r ${monorepoSrc}/${pname} "$out"
+      cp -r ${monorepoSrc}/llvm "$out"
     '' + lib.optionalString (lib.versionAtLeast release_version "14") ''
       cp -r ${monorepoSrc}/third-party "$out"
     '' + lib.optionalString enablePolly ''
-      chmod u+w "$out/${pname}/tools"
-      cp -r ${monorepoSrc}/polly "$out/${pname}/tools"
+      chmod u+w "$out/llvm/tools"
+      cp -r ${monorepoSrc}/polly "$out/llvm/tools"
     '' + lib.optionalString (lib.versionAtLeast release_version "21") ''
       cp -r ${monorepoSrc}/libc "$out"
     '') else src;
 
-  sourceRoot = "${finalAttrs.src.name}/${pname}";
+  sourceRoot = "${finalAttrs.src.name}/llvm";
 
   outputs = [ "out" "lib" "dev" "python" ];
 
