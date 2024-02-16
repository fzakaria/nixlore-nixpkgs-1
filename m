From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ollama,llama-cpp: update ollama and fix llama-cpp shared libs on darwin
Date: Fri, 16 Feb 2024 00:10:55 +0000
Message-ID: <289165.patch.e9b22ae2340e@nixpkgs.nixlore.dev>
In-Reply-To: <289165@nixpkgs.nixlore.dev>
References: <289165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289165/commits/e9b22ae2340e44664b483a2372e546e31103cbf9
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/llama-cpp/package.nix | 13 +++++--
 pkgs/tools/misc/ollama/default.nix    | 54 +++++++++++++++++++--------
 2 files changed, 47 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
index 57b7faf8d629..f99d9f0c3773 100644
--- a/pkgs/by-name/ll/llama-cpp/package.nix
+++ b/pkgs/by-name/ll/llama-cpp/package.nix
@@ -112,21 +112,26 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "BUILD_SHARED_LIBS" true)
   ];
 
-  installPhase = ''
+  installPhase = let
+    library_ext = if stdenv.isDarwin then "dylib" else "so";
+  in ''
     runHook preInstall
 
     mkdir -p $out/bin
     ${lib.optionalString (!static) ''
       mkdir $out/lib
-      cp libggml_shared.so $out/lib
-      cp libllama.so $out/lib
+      cp libggml_shared.${library_ext} $out/lib
+      cp libllama.${library_ext} $out/lib
     ''}
 
     for f in bin/*; do
       test -x "$f" || continue
-      ${lib.optionalString (!static) ''
+      ${lib.optionalString (!static && stdenv.isLinux) ''
         ${patchelf}/bin/patchelf "$f" --set-rpath "$out/lib"
       ''}
+      ${lib.optionalString (!static && stdenv.isDarwin) ''
+        install_name_tool -add_rpath "$out/lib/" "$f"
+      ''}
       cp "$f" $out/bin/llama-cpp-"$(basename "$f")"
     done
 
diff --git a/pkgs/tools/misc/ollama/default.nix b/pkgs/tools/misc/ollama/default.nix
index 2176582e1fe9..b31f62e027d6 100644
--- a/pkgs/tools/misc/ollama/default.nix
+++ b/pkgs/tools/misc/ollama/default.nix
@@ -1,36 +1,58 @@
 { lib
+, stdenv
+, fetchpatch
 , buildGoModule
 , fetchFromGitHub
 , llama-cpp
+, darwin
 }:
 
-buildGoModule rec {
+let
+  version = "0.1.25";
+  llama_lib = (llama-cpp.override {
+      static = false;
+    }).overrideDerivation (oldAttrs: {
+      patches = [
+        (fetchpatch {
+          url = "https://github.com/ollama/ollama/raw/v${version}/llm/patches/01-cache.diff";
+          hash = "sha256-MgaSEMaXyRhmD5SaYABe8zthfgVeWK6IyeK4lHmj8yE=";
+        })
+        (fetchpatch {
+          url = "https://github.com/ollama/ollama/raw/v${version}/llm/patches/02-shutdown.diff";
+          hash = "sha256-5VX8PaN+Yh9erdRARkpUXauuiDMPaCqTBdKjDRpzMRc=";
+        })
+      ];
+    });
+in
+buildGoModule {
   pname = "ollama";
-  version = "0.1.17";
+  version = version;
 
   src = fetchFromGitHub {
     owner = "jmorganca";
     repo = "ollama";
     rev = "v${version}";
-    hash = "sha256-eXukNn9Lu1hF19GEi7S7a96qktsjnmXCUp38gw+3MzY=";
+    hash = "sha256-qrmG+wI3FgQegoW/vgUKOZIpcoVOvPB939+dtIfIIq0=";
   };
 
-  patches = [
-    # disable passing the deprecated gqa flag to llama-cpp-server
-    # see https://github.com/ggerganov/llama.cpp/issues/2975
-    ./disable-gqa.patch
+  buildInputs = [ llama_lib ]
+    ++ llama_lib.buildInputs
+    ++ lib.optionals stdenv.isDarwin
+      (with darwin.apple_sdk.frameworks; [
+        MetalPerformanceShaders
+      ]);
 
-    # replace the call to the bundled llama-cpp-server with the one in the llama-cpp package
-    ./set-llamacpp-path.patch
-  ];
-
-  postPatch = ''
-    substituteInPlace llm/llama.go \
-      --subst-var-by llamaCppServer "${llama-cpp}/bin/llama-cpp-server"
-    substituteInPlace server/routes_test.go --replace "0.0.0" "${version}"
+  postPatch = let
+    platformName = (lib.strings.toLower stdenv.targetPlatform.uname.system);
+    platformArch = stdenv.targetPlatform.linuxArch;
+  in ''
+    mkdir -p llm/llama.cpp/build/${platformName}/${platformArch}/foo/
+    [ -r "${llama_lib}/bin/ggml-metal.metal" ] && cp "${llama_lib}/bin/ggml-metal.metal" llm/llama.cpp/ggml-metal.metal
+    cp -r "${lib.attrsets.getLib llama_lib}/lib" llm/llama.cpp/build/${platformName}/${platformArch}/foo/
+    substituteInPlace version/version.go --replace-fail "0.0.0" "${version}"
   '';
 
-  vendorHash = "sha256-yGdCsTJtvdwHw21v0Ot6I8gxtccAvNzZyRu1T0vaius=";
+  vendorHash = "sha256-wXRbfnkbeXPTOalm7SFLvHQ9j46S/yLNbFy+OWNSamQ=";
 
   ldflags = [
     "-s"
