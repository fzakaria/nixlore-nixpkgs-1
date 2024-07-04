From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] ollama: sort attributes in the phase order
Date: Thu, 04 Jul 2024 20:21:24 +0000
Message-ID: <324659.patch.dd8babb44bcc@nixpkgs.nixlore.dev>
In-Reply-To: <324659@nixpkgs.nixlore.dev>
References: <324659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324659/commits/dd8babb44bcc5cd40735a48b69e85d43edb703bd
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/ollama/package.nix | 59 +++++++++++++++---------------
 1 file changed, 30 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
index 038ad0e90d9c..6f7b596e064b 100644
--- a/pkgs/by-name/ol/ollama/package.nix
+++ b/pkgs/by-name/ol/ollama/package.nix
@@ -133,7 +133,6 @@ let
   ];
   wrapperArgs = builtins.concatStringsSep " " wrapperOptions;
 
-
   goBuild =
     if enableCuda then
       buildGoModule.override { stdenv = overrideCC stdenv gcc12; }
@@ -141,14 +140,24 @@ let
       buildGoModule;
   inherit (lib) licenses platforms maintainers;
 in
-goBuild ((lib.optionalAttrs enableRocm {
-  ROCM_PATH = rocmPath;
-  CLBlast_DIR = "${clblast}/lib/cmake/CLBlast";
-}) // (lib.optionalAttrs enableCuda {
-  CUDA_LIB_DIR = "${cudaSharedLibs}/lib";
-}) // {
+goBuild {
   inherit pname version src vendorHash;
 
+  patches = [
+    # disable uses of `git` in the `go generate` script
+    # ollama's build script assumes the source is a git repo, but nix removes the git directory
+    # this also disables necessary patches contained in `ollama/llm/patches/`
+    # those patches are added to `llamacppPatches`, and reapplied here in the patch phase
+    ./disable-git.patch
+    # disable a check that unnecessarily exits compilation during rocm builds
+    # since `rocmPath` is in `LD_LIBRARY_PATH`, ollama uses rocm correctly
+    ./disable-lib-check.patch
+  ] ++ llamacppPatches;
+  postPatch = ''
+    # replace inaccurate version number with actual release version
+    substituteInPlace version/version.go --replace-fail 0.0.0 '${version}'
+  '';
+
   nativeBuildInputs = [
     cmake
   ] ++ lib.optionals enableRocm [
@@ -170,33 +179,17 @@ goBuild ((lib.optionalAttrs enableRocm {
   ] ++ lib.optionals stdenv.isDarwin
     metalFrameworks;
 
-  patches = [
-    # disable uses of `git` in the `go generate` script
-    # ollama's build script assumes the source is a git repo, but nix removes the git directory
-    # this also disables necessary patches contained in `ollama/llm/patches/`
-    # those patches are added to `llamacppPatches`, and reapplied here in the patch phase
-    ./disable-git.patch
-    # disable a check that unnecessarily exits compilation during rocm builds
-    # since `rocmPath` is in `LD_LIBRARY_PATH`, ollama uses rocm correctly
-    ./disable-lib-check.patch
-  ] ++ llamacppPatches;
-  postPatch = ''
-    # replace inaccurate version number with actual release version
-    substituteInPlace version/version.go --replace-fail 0.0.0 '${version}'
-  '';
+  env = lib.optionalAttrs enableRocm {
+    ROCM_PATH = "${rocmPath}";
+    CLBlast_DIR = "${clblast}/lib/cmake/CLBlast";
+  } // lib.optionalAttrs enableCuda { CUDA_LIB_DIR = "${cudaSharedLibs}/lib"; } ;
+
   preBuild = ''
     # disable uses of `git`, since nix removes the git directory
     export OLLAMA_SKIP_PATCHING=true
     # build llama.cpp libraries for ollama
     go generate ./...
   '';
-  postFixup = ''
-    # the app doesn't appear functional at the moment, so hide it
-    mv "$out/bin/app" "$out/bin/.ollama-app"
-  '' + lib.optionalString (enableRocm || enableCuda) ''
-    # expose runtime libraries necessary to use the gpu
-    wrapProgram "$out/bin/ollama" ${wrapperArgs}
-  '';
 
   ldflags = [
     "-s"
@@ -205,6 +198,14 @@ goBuild ((lib.optionalAttrs enableRocm {
     "-X=github.com/ollama/ollama/server.mode=release"
   ];
 
+  postFixup = ''
+    # the app doesn't appear functional at the moment, so hide it
+    mv "$out/bin/app" "$out/bin/.ollama-app"
+  '' + lib.optionalString (enableRocm || enableCuda) ''
+    # expose runtime libraries necessary to use the gpu
+    wrapProgram "$out/bin/ollama" ${wrapperArgs}
+  '';
+
   passthru.tests = {
     inherit ollama;
     service = nixosTests.ollama;
@@ -229,4 +230,4 @@ goBuild ((lib.optionalAttrs enableRocm {
     mainProgram = "ollama";
     maintainers = with maintainers; [ abysssol dit7ya elohmeier roydubnium ];
   };
-})
+}
