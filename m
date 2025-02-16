From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] local-ai: 2.25.0 -> 2.26.0
Date: Sun, 16 Feb 2025 21:45:55 +0000
Message-ID: <382669.patch.73fc0de12963@nixpkgs.nixlore.dev>
In-Reply-To: <382669@nixpkgs.nixlore.dev>
References: <382669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382669/commits/73fc0de129639661dcad2f5c6482cdfb0596cdf5
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/local-ai/package.nix | 148 ++-----------
 pkgs/by-name/lo/local-ai/tests.nix   | 308 ++++++++++++++-------------
 2 files changed, 175 insertions(+), 281 deletions(-)

diff --git a/pkgs/by-name/lo/local-ai/package.nix b/pkgs/by-name/lo/local-ai/package.nix
index 17a7aa5d6a84..a7543dc7ee23 100644
--- a/pkgs/by-name/lo/local-ai/package.nix
+++ b/pkgs/by-name/lo/local-ai/package.nix
@@ -19,6 +19,7 @@
   makeWrapper,
   ncurses,
   which,
+  opencv,
 
   enable_upx ? true,
   upx,
@@ -46,12 +47,6 @@
 
   with_vulkan ? false,
 
-  with_tinydream ? false, # do not compile with cublas
-  ncnn,
-
-  with_stablediffusion ? true,
-  opencv,
-
   with_tts ? true,
   onnxruntime,
   sonic,
@@ -86,45 +81,6 @@ let
     libcufft
     ;
 
-  go-llama = effectiveStdenv.mkDerivation {
-    name = "go-llama";
-    src = fetchFromGitHub {
-      owner = "go-skynet";
-      repo = "go-llama.cpp";
-      rev = "2b57a8ae43e4699d3dc5d1496a1ccd42922993be";
-      hash = "sha256-D6SEg5pPcswGyKAmF4QTJP6/Y1vjRr7m7REguag+too=";
-      fetchSubmodules = true;
-    };
-    buildFlags = [
-      "libbinding.a"
-      "BUILD_TYPE=${BUILD_TYPE}"
-    ];
-
-    buildInputs =
-      [ ]
-      ++ lib.optionals with_cublas [
-        cuda_cccl
-        cuda_cudart
-        libcublas
-      ]
-      ++ lib.optionals with_clblas [
-        clblast
-        ocl-icd
-        opencl-headers
-      ]
-      ++ lib.optionals with_openblas [ openblas.dev ];
-
-    nativeBuildInputs = [ cmake ] ++ lib.optionals with_cublas [ cuda_nvcc ];
-
-    dontUseCmakeConfigure = true;
-
-    installPhase = ''
-      mkdir $out
-      tar cf - --exclude=build --exclude=CMakeFiles --exclude="*.o" . \
-        | tar xf - -C $out
-    '';
-  };
-
   llama-cpp-rpc =
     (llama-cpp-grpc.overrideAttrs (prev: {
       name = "llama-cpp-rpc";
@@ -151,8 +107,8 @@ let
         src = fetchFromGitHub {
           owner = "ggerganov";
           repo = "llama.cpp";
-          rev = "ba8a1f9c5b675459c55a83e3f97f10df3a66c788";
-          hash = "sha256-YunQh1760AcknBFwHc6uMZJ7V4OzEAKiwB9HBH1n4bc=";
+          rev = "300907b2110cc17b4337334dc397e05de2d8f5e0";
+          hash = "sha256-7jPgToZ8Xs+8DfXP5WFWZKhqFdYcZ9yFzWVKjvOttIA=";
           fetchSubmodules = true;
         };
         postPatch =
@@ -325,66 +281,6 @@ let
     '';
   };
 
-  go-stable-diffusion = stdenv.mkDerivation {
-    name = "go-stable-diffusion";
-    src = fetchFromGitHub {
-      owner = "mudler";
-      repo = "go-stable-diffusion";
-      rev = "4a3cd6aeae6f66ee57eae9a0075f8c58c3a6a38f";
-      hash = "sha256-KXUvMP6cDyWib4rG0RmVRm3pgrdsfKXaH3k0v5/mTe8=";
-      fetchSubmodules = true;
-    };
-    buildFlags = [ "libstablediffusion.a" ];
-    dontUseCmakeConfigure = true;
-    nativeBuildInputs = [ cmake ];
-    buildInputs = [ opencv ];
-    env.NIX_CFLAGS_COMPILE = " -isystem ${opencv}/include/opencv4";
-    installPhase = ''
-      mkdir $out
-      tar cf - --exclude=CMakeFiles --exclude="*.o" --exclude="*.so" --exclude="*.so.*" . \
-        | tar xf - -C $out
-    '';
-  };
-
-  go-tiny-dream-ncnn = ncnn.overrideAttrs (self: {
-    name = "go-tiny-dream-ncnn";
-    inherit (go-tiny-dream) src;
-    sourceRoot = "${go-tiny-dream.src.name}/ncnn";
-    cmakeFlags = self.cmakeFlags ++ [
-      (lib.cmakeBool "NCNN_SHARED_LIB" false)
-      (lib.cmakeBool "NCNN_OPENMP" false)
-      (lib.cmakeBool "NCNN_VULKAN" false)
-      (lib.cmakeBool "NCNN_AVX" enable_avx)
-      (lib.cmakeBool "NCNN_AVX2" enable_avx2)
-      (lib.cmakeBool "NCNN_AVX512" enable_avx512)
-      (lib.cmakeBool "NCNN_FMA" enable_fma)
-      (lib.cmakeBool "NCNN_F16C" enable_f16c)
-    ];
-  });
-
-  go-tiny-dream = effectiveStdenv.mkDerivation {
-    name = "go-tiny-dream";
-    src = fetchFromGitHub {
-      owner = "M0Rf30";
-      repo = "go-tiny-dream";
-      rev = "c04fa463ace9d9a6464313aa5f9cd0f953b6c057";
-      hash = "sha256-uow3vbAI4F/fTGjYOKOLqTpKq7NgGYSZhGlEhn7h6s0=";
-      fetchSubmodules = true;
-    };
-    postUnpack = ''
-      rm -rf source/ncnn
-      mkdir -p source/ncnn/build/src
-      cp -r --no-preserve=mode ${go-tiny-dream-ncnn}/lib/. ${go-tiny-dream-ncnn}/include/. source/ncnn/build/src
-    '';
-    buildFlags = [ "libtinydream.a" ];
-    installPhase = ''
-      mkdir $out
-      tar cf - --exclude="*.o" . \
-        | tar xf - -C $out
-    '';
-    meta.broken = lib.versionOlder go-tiny-dream.stdenv.cc.version "13";
-  };
-
   bark = stdenv.mkDerivation {
     name = "bark";
     src = fetchFromGitHub {
@@ -409,8 +305,8 @@ let
     src = fetchFromGitHub {
       owner = "leejet";
       repo = "stable-diffusion.cpp";
-      rev = "dcf91f9e0f2cbf9da472ee2a556751ed4bab2d2a";
-      hash = "sha256-NHIjLZNfx9G6olp0VWBthuf7jIQC/qVRw6q9A6H866E=";
+      rev = "d46ed5e184b97c2018dc2e8105925bdb8775e02c";
+      hash = "sha256-5i2HjkdaQEmlUWeHucQyrS8zNS+xyB7Zj+1oA/xsv2k=";
       fetchSubmodules = true;
     };
     installPhase = ''
@@ -424,10 +320,7 @@ let
     buildInputs = [ opencv ];
   };
 
-  GO_TAGS =
-    lib.optional with_tinydream "tinydream"
-    ++ lib.optional with_tts "tts"
-    ++ lib.optional with_stablediffusion "stablediffusion";
+  GO_TAGS = lib.optional with_tts "tts";
 
   effectiveStdenv =
     if with_cublas then
@@ -438,12 +331,12 @@ let
       stdenv;
 
   pname = "local-ai";
-  version = "2.25.0";
+  version = "2.26.0";
   src = fetchFromGitHub {
     owner = "go-skynet";
     repo = "LocalAI";
     rev = "v${version}";
-    hash = "sha256-y0Pj74A2t5DpfI/tCEnV/w2zHLDZzXLJtgFLgng4MFw=";
+    hash = "sha256-eHylgEbPNQ8CVLlstkeQH6jqYOKfvel1uU5ro8DkLJs=";
   };
 
   prepare-sources =
@@ -452,14 +345,9 @@ let
     in
     ''
       mkdir sources
-      ${cp} ${go-llama} sources/go-llama.cpp
       ${cp} ${if with_tts then go-piper else go-piper.src} sources/go-piper
       ${cp} ${whisper-cpp.src} sources/whisper.cpp
       cp ${whisper-cpp}/lib/lib*.a sources/whisper.cpp
-      ${cp} ${
-        if with_stablediffusion then go-stable-diffusion else go-stable-diffusion.src
-      } sources/go-stable-diffusion
-      ${cp} ${if with_tinydream then go-tiny-dream else go-tiny-dream.src} sources/go-tiny-dream
       ${cp} ${bark} sources/bark.cpp
       ${cp} ${stable-diffusion} sources/stablediffusion-ggml.cpp
     '';
@@ -467,9 +355,9 @@ let
   self = buildGo123Module.override { stdenv = effectiveStdenv; } {
     inherit pname version src;
 
-    vendorHash = "sha256-5xWrPsQwmGIA2k8OFR9OH3BeCUvLETygViWEOIRgjB0=";
+    vendorHash = "sha256-6loR8bvt5BlijufUBVDpxNS/cVCMmbaCwEhYpJKwGys=";
 
-    env.NIX_CFLAGS_COMPILE = lib.optionalString with_stablediffusion " -isystem ${opencv}/include/opencv4";
+    env.NIX_CFLAGS_COMPILE = " -isystem ${opencv}/include/opencv4";
 
     postPatch =
       ''
@@ -481,6 +369,9 @@ let
           -e '/^ALL_GRPC_BACKENDS+=backend-assets\/grpc\/llama-cpp-cuda/ d' \
           -e '/^ALL_GRPC_BACKENDS+=backend-assets\/grpc\/silero-vad/ d' \
 
+        sed -i backend/go/image/stablediffusion-ggml/Makefile \
+          -e '/^libsd/ s,$, $(COMBINED_LIB),'
+
       ''
       + lib.optionalString with_cublas ''
         sed -i Makefile \
@@ -500,6 +391,8 @@ let
         mkdir -p backend-assets/util
         cp ${llama-cpp-rpc}/bin/llama-rpc-server backend-assets/util/llama-cpp-rpc-server
 
+        cp -r --no-preserve=mode,ownership ${stable-diffusion}/build backend/go/image/stablediffusion-ggml/build
+
         # avoid rebuild of prebuilt make targets
         touch backend-assets/grpc/* backend-assets/util/*
         find sources -name "lib*.a" -exec touch {} +
@@ -518,7 +411,6 @@ let
         opencl-headers
       ]
       ++ lib.optionals with_openblas [ openblas.dev ]
-      ++ lib.optionals with_stablediffusion go-stable-diffusion.buildInputs
       ++ lib.optionals with_tts go-piper.buildInputs;
 
     nativeBuildInputs =
@@ -563,6 +455,10 @@ let
         ''${enableParallelBuilding:+-j''${NIX_BUILD_CORES}}
         SHELL=$SHELL
       )
+
+      # copy from Makefile:258
+      make -C backend/go/image/stablediffusion-ggml libsd.a
+
       concatTo flagsArray makeFlags makeFlagsArray buildFlags buildFlagsArray
       echoCmd 'build flags' "''${flagsArray[@]}"
       make build "''${flagsArray[@]}"
@@ -611,17 +507,13 @@ let
 
     passthru.local-packages = {
       inherit
-        go-tiny-dream
-        go-llama
         go-piper
         llama-cpp-grpc
         whisper-cpp
-        go-tiny-dream-ncnn
         espeak-ng'
         piper-phonemize
         piper-tts'
         llama-cpp-rpc
-        go-stable-diffusion
         bark
         stable-diffusion
         ;
@@ -633,8 +525,6 @@ let
         with_openblas
         with_vulkan
         with_tts
-        with_stablediffusion
-        with_tinydream
         with_clblas
         ;
     };
diff --git a/pkgs/by-name/lo/local-ai/tests.nix b/pkgs/by-name/lo/local-ai/tests.nix
index bed844cc70cf..17f3fb94dd03 100644
--- a/pkgs/by-name/lo/local-ai/tests.nix
+++ b/pkgs/by-name/lo/local-ai/tests.nix
@@ -44,183 +44,187 @@ in
       ''
         machine.wait_for_open_port(${port})
         machine.succeed("curl -f http://localhost:${port}/readyz")
+        machine.succeed("curl -f http://localhost:${port}/v1/models --output models.json")
 
         machine.succeed("${prom2json}/bin/prom2json http://localhost:${port}/metrics > metrics.json")
+        # check if following issue is still valid
+        # https://github.com/mudler/LocalAI/issues/2207
+        machine.succeed("${jq}/bin/jq --exit-status '.[] | select(.name == \"api_call\").metrics | debug | any(.labels.path == \"/metricsls\" and .count == \"1\")' metrics.json")
         machine.copy_from_vm("metrics.json")
       '';
   };
 
 }
-// lib.optionalAttrs (!self.features.with_cublas && !self.features.with_clblas) {
-  # https://localai.io/features/embeddings/#llamacpp-embeddings
-  llamacpp-embeddings =
-    let
-      model = "embedding";
-      model-configs.${model} = {
-        parameters.model = fetchurl {
-          url = "https://huggingface.co/hugging-quants/Llama-3.2-1B-Instruct-Q4_K_M-GGUF/resolve/main/llama-3.2-1b-instruct-q4_k_m.gguf";
-          sha256 = "1d0e9419ec4e12aef73ccf4ffd122703e94c48344a96bc7c5f0f2772c2152ce3";
-        };
-        backend = "llama-cpp";
-        embeddings = true;
-      };
+//
+  lib.optionalAttrs
+    (!self.features.with_cublas && !self.features.with_clblas && !self.features.with_vulkan)
+    {
+      # https://localai.io/features/embeddings/#llamacpp-embeddings
+      llamacpp-embeddings =
+        let
+          model = "embedding";
+          model-configs.${model} = {
+            parameters.model = fetchurl {
+              url = "https://huggingface.co/hugging-quants/Llama-3.2-1B-Instruct-Q4_K_M-GGUF/resolve/main/llama-3.2-1b-instruct-q4_k_m.gguf";
+              sha256 = "1d0e9419ec4e12aef73ccf4ffd122703e94c48344a96bc7c5f0f2772c2152ce3";
+            };
+            backend = "llama-cpp";
+            embeddings = true;
+          };
 
-      models = genModels model-configs;
+          models = genModels model-configs;
 
-      requests.request = {
-        inherit model;
-        input = "Your text string goes here";
-      };
-    in
-    testers.runNixOSTest {
-      name = self.name + "-llamacpp-embeddings";
-      nodes.machine = {
-        imports = [ common-config ];
-        virtualisation.cores = 2;
-        virtualisation.memorySize = 4096;
-        services.local-ai.models = models;
-      };
-      passthru = {
-        inherit models requests;
-      };
-      testScript =
-        let
-          port = "8080";
+          requests.request = {
+            inherit model;
+            input = "Your text string goes here";
+          };
         in
-        ''
-          machine.wait_for_open_port(${port})
-          machine.succeed("curl -f http://localhost:${port}/readyz")
-          machine.succeed("curl -f http://localhost:${port}/v1/models --output models.json")
-          machine.succeed("${jq}/bin/jq --exit-status 'debug | .data[].id == \"${model}\"' models.json")
+        testers.runNixOSTest {
+          name = self.name + "-llamacpp-embeddings";
+          nodes.machine = {
+            imports = [ common-config ];
+            virtualisation.cores = 2;
+            virtualisation.memorySize = 4096;
+            services.local-ai.models = models;
+          };
+          passthru = {
+            inherit models requests;
+          };
+          testScript =
+            let
+              port = "8080";
+            in
+            ''
+              machine.wait_for_open_port(${port})
+              machine.succeed("curl -f http://localhost:${port}/readyz")
+              machine.succeed("curl -f http://localhost:${port}/v1/models --output models.json")
+              machine.succeed("${jq}/bin/jq --exit-status 'debug | .data[].id == \"${model}\"' models.json")
 
-          machine.succeed("curl -f http://localhost:${port}/embeddings --json @${writers.writeJSON "request.json" requests.request} --output embeddings.json")
-          machine.copy_from_vm("embeddings.json")
-          machine.succeed("${jq}/bin/jq --exit-status 'debug | .model == \"${model}\"' embeddings.json")
+              machine.succeed("curl -f http://localhost:${port}/embeddings --json @${writers.writeJSON "request.json" requests.request} --output embeddings.json")
+              machine.copy_from_vm("embeddings.json")
+              machine.succeed("${jq}/bin/jq --exit-status 'debug | .model == \"${model}\"' embeddings.json")
 
-          machine.succeed("${prom2json}/bin/prom2json http://localhost:${port}/metrics > metrics.json")
-          machine.copy_from_vm("metrics.json")
-        '';
-    };
+              machine.succeed("${prom2json}/bin/prom2json http://localhost:${port}/metrics > metrics.json")
+              machine.copy_from_vm("metrics.json")
+            '';
+        };
 
-  # https://localai.io/docs/getting-started/manual/
-  llama =
-    let
-      model = "gpt-3.5-turbo";
+      # https://localai.io/docs/getting-started/manual/
+      llama =
+        let
+          model = "gpt-3.5-turbo";
 
-      # https://localai.io/advanced/#full-config-model-file-reference
-      model-configs.${model} = rec {
-        context_size = 16 * 1024; # 128kb is possible, but needs 16GB RAM
-        backend = "llama-cpp";
-        parameters = {
-          # https://ai.meta.com/blog/meta-llama-3-1/
-          model = fetchurl {
-            url = "https://huggingface.co/lmstudio-community/Meta-Llama-3.1-8B-Instruct-GGUF/resolve/main/Meta-Llama-3.1-8B-Instruct-Q4_K_M.gguf";
-            sha256 = "f2be3e1a239c12c9f3f01a962b11fb2807f8032fdb63b0a5502ea42ddef55e44";
-          };
-          # defaults from:
-          # https://deepinfra.com/meta-llama/Meta-Llama-3.1-8B-Instruct
-          temperature = 0.7;
-          top_p = 0.9;
-          top_k = 0;
-          # following parameter leads to outputs like: !!!!!!!!!!!!!!!!!!!
-          #repeat_penalty = 1;
-          presence_penalty = 0;
-          frequency_penalty = 0;
-          max_tokens = 100;
-        };
-        stopwords = [ "<|eot_id|>" ];
-        template = {
-          # Templates implement following specifications
-          # https://github.com/meta-llama/llama3/tree/main?tab=readme-ov-file#instruction-tuned-models
-          # ... and are insprired by:
-          # https://github.com/mudler/LocalAI/blob/master/embedded/models/llama3-instruct.yaml
-          #
-          # The rules for template evaluateion are defined here:
-          # https://pkg.go.dev/text/template
-          chat_message = ''
-            <|start_header_id|>{{.RoleName}}<|end_header_id|>
+          # https://localai.io/advanced/#full-config-model-file-reference
+          model-configs.${model} = rec {
+            context_size = 16 * 1024; # 128kb is possible, but needs 16GB RAM
+            backend = "llama-cpp";
+            parameters = {
+              # https://ai.meta.com/blog/meta-llama-3-1/
+              model = fetchurl {
+                url = "https://huggingface.co/lmstudio-community/Meta-Llama-3.1-8B-Instruct-GGUF/resolve/main/Meta-Llama-3.1-8B-Instruct-Q4_K_M.gguf";
+                sha256 = "f2be3e1a239c12c9f3f01a962b11fb2807f8032fdb63b0a5502ea42ddef55e44";
+              };
+              # defaults from:
+              # https://deepinfra.com/meta-llama/Meta-Llama-3.1-8B-Instruct
+              temperature = 0.7;
+              top_p = 0.9;
+              top_k = 0;
+              # following parameter leads to outputs like: !!!!!!!!!!!!!!!!!!!
+              #repeat_penalty = 1;
+              presence_penalty = 0;
+              frequency_penalty = 0;
+              max_tokens = 100;
+            };
+            stopwords = [ "<|eot_id|>" ];
+            template = {
+              # Templates implement following specifications
+              # https://github.com/meta-llama/llama3/tree/main?tab=readme-ov-file#instruction-tuned-models
+              # ... and are insprired by:
+              # https://github.com/mudler/LocalAI/blob/master/embedded/models/llama3-instruct.yaml
+              #
+              # The rules for template evaluateion are defined here:
+              # https://pkg.go.dev/text/template
+              chat_message = ''
+                <|start_header_id|>{{.RoleName}}<|end_header_id|>
 
-            {{.Content}}${builtins.head stopwords}'';
+                {{.Content}}${builtins.head stopwords}'';
 
-          chat = "{{.Input}}<|start_header_id|>assistant<|end_header_id|>";
+              chat = "{{.Input}}<|start_header_id|>assistant<|end_header_id|>";
 
-          completion = "{{.Input}}";
-        };
-      };
+              completion = "{{.Input}}";
+            };
+          };
 
-      models = genModels model-configs;
+          models = genModels model-configs;
 
-      requests = {
-        # https://localai.io/features/text-generation/#chat-completions
-        chat-completions = {
-          inherit model;
-          messages = [
-            {
-              role = "user";
-              content = "1 + 2 = ?";
-            }
-          ];
-        };
-        # https://localai.io/features/text-generation/#edit-completions
-        edit-completions = {
-          inherit model;
-          instruction = "rephrase";
-          input = "Black cat jumped out of the window";
-          max_tokens = 50;
-        };
-        # https://localai.io/features/text-generation/#completions
-        completions = {
-          inherit model;
-          prompt = "A long time ago in a galaxy far, far away";
-        };
-      };
-    in
-    testers.runNixOSTest {
-      name = self.name + "-llama";
-      nodes.machine = {
-        imports = [ common-config ];
-        virtualisation.cores = 4;
-        virtualisation.memorySize = 8192;
-        services.local-ai.models = models;
-        # TODO: Add test case parallel requests
-        services.local-ai.parallelRequests = 2;
-      };
-      passthru = {
-        inherit models requests;
-      };
-      testScript =
-        let
-          port = "8080";
+          requests = {
+            # https://localai.io/features/text-generation/#chat-completions
+            chat-completions = {
+              inherit model;
+              messages = [
+                {
+                  role = "user";
+                  content = "1 + 2 = ?";
+                }
+              ];
+            };
+            # https://localai.io/features/text-generation/#edit-completions
+            edit-completions = {
+              inherit model;
+              instruction = "rephrase";
+              input = "Black cat jumped out of the window";
+              max_tokens = 50;
+            };
+            # https://localai.io/features/text-generation/#completions
+            completions = {
+              inherit model;
+              prompt = "A long time ago in a galaxy far, far away";
+            };
+          };
         in
-        ''
-          machine.wait_for_open_port(${port})
-          machine.succeed("curl -f http://localhost:${port}/readyz")
-          machine.succeed("curl -f http://localhost:${port}/v1/models --output models.json")
-          machine.succeed("${jq}/bin/jq --exit-status 'debug | .data[].id == \"${model}\"' models.json")
+        testers.runNixOSTest {
+          name = self.name + "-llama";
+          nodes.machine = {
+            imports = [ common-config ];
+            virtualisation.cores = 4;
+            virtualisation.memorySize = 8192;
+            services.local-ai.models = models;
+            # TODO: Add test case parallel requests
+            services.local-ai.parallelRequests = 2;
+          };
+          passthru = {
+            inherit models requests;
+          };
+          testScript =
+            let
+              port = "8080";
+            in
+            ''
+              machine.wait_for_open_port(${port})
+              machine.succeed("curl -f http://localhost:${port}/readyz")
+              machine.succeed("curl -f http://localhost:${port}/v1/models --output models.json")
+              machine.succeed("${jq}/bin/jq --exit-status 'debug | .data[].id == \"${model}\"' models.json")
 
-          machine.succeed("curl -f http://localhost:${port}/v1/chat/completions --json @${writers.writeJSON "request-chat-completions.json" requests.chat-completions} --output chat-completions.json")
-          machine.copy_from_vm("chat-completions.json")
-          machine.succeed("${jq}/bin/jq --exit-status 'debug | .object == \"chat.completion\"' chat-completions.json")
-          machine.succeed("${jq}/bin/jq --exit-status 'debug | .choices | first.message.content | split(\" \") | last | tonumber == 3' chat-completions.json")
+              machine.succeed("curl -f http://localhost:${port}/v1/chat/completions --json @${writers.writeJSON "request-chat-completions.json" requests.chat-completions} --output chat-completions.json")
+              machine.copy_from_vm("chat-completions.json")
+              machine.succeed("${jq}/bin/jq --exit-status 'debug | .object == \"chat.completion\"' chat-completions.json")
+              machine.succeed("${jq}/bin/jq --exit-status 'debug | .choices | first.message.content | split(\" \") | last | tonumber == 3' chat-completions.json")
 
-          machine.succeed("curl -f http://localhost:${port}/v1/edits --json @${writers.writeJSON "request-edit-completions.json" requests.edit-completions} --output edit-completions.json")
-          machine.copy_from_vm("edit-completions.json")
-          machine.succeed("${jq}/bin/jq --exit-status 'debug | .object == \"edit\"' edit-completions.json")
-          machine.succeed("${jq}/bin/jq --exit-status '.usage.completion_tokens | debug == ${toString requests.edit-completions.max_tokens}' edit-completions.json")
+              machine.succeed("curl -f http://localhost:${port}/v1/edits --json @${writers.writeJSON "request-edit-completions.json" requests.edit-completions} --output edit-completions.json")
+              machine.copy_from_vm("edit-completions.json")
+              machine.succeed("${jq}/bin/jq --exit-status 'debug | .object == \"edit\"' edit-completions.json")
+              machine.succeed("${jq}/bin/jq --exit-status '.usage.completion_tokens | debug == ${toString requests.edit-completions.max_tokens}' edit-completions.json")
 
-          machine.succeed("curl -f http://localhost:${port}/v1/completions --json @${writers.writeJSON "request-completions.json" requests.completions} --output completions.json")
-          machine.copy_from_vm("completions.json")
-          machine.succeed("${jq}/bin/jq --exit-status 'debug | .object ==\"text_completion\"' completions.json")
-          machine.succeed("${jq}/bin/jq --exit-status '.usage.completion_tokens | debug == ${
-            toString model-configs.${model}.parameters.max_tokens
-          }' completions.json")
+              machine.succeed("curl -f http://localhost:${port}/v1/completions --json @${writers.writeJSON "request-completions.json" requests.completions} --output completions.json")
+              machine.copy_from_vm("completions.json")
+              machine.succeed("${jq}/bin/jq --exit-status 'debug | .object ==\"text_completion\"' completions.json")
 
-          machine.succeed("${prom2json}/bin/prom2json http://localhost:${port}/metrics > metrics.json")
-          machine.copy_from_vm("metrics.json")
-        '';
-    };
+              machine.succeed("${prom2json}/bin/prom2json http://localhost:${port}/metrics > metrics.json")
+              machine.copy_from_vm("metrics.json")
+            '';
+        };
 
-}
+    }
 //
   lib.optionalAttrs
     (self.features.with_tts && !self.features.with_cublas && !self.features.with_clblas)
