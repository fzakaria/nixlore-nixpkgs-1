From: "codebam" <codebam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Sat, 22 Mar 2025 15:58:29 +0000
Message-ID: <367695.c2745331870@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2745331870
X-GitHub-Login: codebam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried to build ollama + rocm gfx1100 using this override
```
    ollama = {
      enable = true;
      acceleration = "rocm";
      environmentVariables = {
        HSA_OVERRIDE_GFX_VERSION = "11.0.0";
      };
    };
...
nixpkgs.config.rocmSupport = true;
nixpkgs.overlays = [
  (final: prev: {
    rocmPackages_6 = inputs.rocm.legacyPackages.${pkgs.system}.rocmPackages_6.gfx1100;
    ollama = inputs.rocm.legacyPackages.${pkgs.system}.ollama;
  })
];
```

got this error:
```
error: builder for '/nix/store/5c0azcs6c77nkkilvb066vfrcx3shrja-ollama-0.6.0.drv' failed with exit code 1;
       last 25 log lines:
       > /build/source/ml/backend/ggml/ggml/src/ggml-cuda/template-instances/../mmq.cuh:2502:24: warning: loop not unrolled: the optimizer was unable to perform the requested transformation; the transformation might be disabled or specified as part of an unsupported transformation ordering [-Wpass-failed=transform-warning]
       > /build/source/ml/backend/ggml/ggml/src/ggml-cuda/template-instances/../mmq.cuh:2502:24: warning: loop not unrolled: the optimizer was unable to perform the requested transformation; the transformation might be disabled or specified as part of an unsupported transformation ordering [-Wpass-failed=transform-warning]
       > /build/source/ml/backend/ggml/ggml/src/ggml-cuda/template-instances/../mmq.cuh:2502:24: warning: loop not unrolled: the optimizer was unable to perform the requested transformation; the transformation might be disabled or specified as part of an unsupported transformation ordering [-Wpass-failed=transform-warning]
       > /build/source/ml/backend/ggml/ggml/src/ggml-cuda/template-instances/../mmq.cuh:2502:24: warning: loop not unrolled: the optimizer was unable to perform the requested transformation; the transformation might be disabled or specified as part of an unsupported transformation ordering [-Wpass-failed=transform-warning]
       > /build/source/ml/backend/ggml/ggml/src/ggml-cuda/template-instances/../mmq.cuh:2502:24: warning: loop not unrolled: the optimizer was unable to perform the requested transformation; the transformation might be disabled or specified as part of an unsupported transformation ordering [-Wpass-failed=transform-warning]
       > /build/source/ml/backend/ggml/ggml/src/ggml-cuda/template-instances/../mmq.cuh:2502:24: warning: loop not unrolled: the optimizer was unable to perform the requested transformation; the transformation might be disabled or specified as part of an unsupported transformation ordering [-Wpass-failed=transform-warning]
       > /build/source/ml/backend/ggml/ggml/src/ggml-cuda/template-instances/../mmq.cuh:2502:24: warning: loop not unrolled: the optimizer was unable to perform the requested transformation; the transformation might be disabled or specified as part of an unsupported transformation ordering [-Wpass-failed=transform-warning]
       > /build/source/ml/backend/ggml/ggml/src/ggml-cuda/template-instances/../mmq.cuh:2502:24: warning: loop not unrolled: the optimizer was unable to perform the requested transformation; the transformation might be disabled or specified as part of an unsupported transformation ordering [-Wpass-failed=transform-warning]
       > /build/source/ml/backend/ggml/ggml/src/ggml-cuda/template-instances/../mmq.cuh:2502:24: warning: loop not unrolled: the optimizer was unable to perform the requested transformation; the transformation might be disabled or specified as part of an unsupported transformation ordering [-Wpass-failed=transform-warning]
       > /build/source/ml/backend/ggml/ggml/src/ggml-cuda/template-instances/../mmq.cuh:2502:24: warning: loop not unrolled: the optimizer was unable to perform the requested transformation; the transformation might be disabled or specified as part of an unsupported transformation ordering [-Wpass-failed=transform-warning]
       > /build/source/ml/backend/ggml/ggml/src/ggml-cuda/template-instances/../mmq.cuh:2502:24: warning: loop not unrolled: the optimizer was unable to perform the requested transformation; the transformation might be disabled or specified as part of an unsupported transformation ordering [-Wpass-failed=transform-warning]
       > /build/source/ml/backend/ggml/ggml/src/ggml-cuda/template-instances/../mmq.cuh:2502:24: warning: loop not unrolled: the optimizer was unable to perform the requested transformation; the transformation might be disabled or specified as part of an unsupported transformation ordering [-Wpass-failed=transform-warning]
       > /build/source/ml/backend/ggml/ggml/src/ggml-cuda/template-instances/../mmq.cuh:2502:24: warning: loop not unrolled: the optimizer was unable to perform the requested transformation; the transformation might be disabled or specified as part of an unsupported transformation ordering [-Wpass-failed=transform-warning]
       > 56 warnings generated when compiling for gfx942.
       > Job completed: /build/mmq-instance-q2_k-gfx942-163842.o
       > Job completed: CMakeFiles/ggml-hip.dir/__/ggml-cuda/template-instances/mmq-instance-q2_k.cu.o
       > [100%] Linking HIP shared module ../../../../../../lib/ollama/libggml-hip.so
       > [100%] Built target ggml-hip
       > Building subPackage .
       > # strings
       > /nix/store/cfjhl0kn7xc65466pha9fkrvigw3g72n-go-1.24.1/share/go/src/strings/replace.go:246:34: undefined: HasPrefix
       > /nix/store/cfjhl0kn7xc65466pha9fkrvigw3g72n-go-1.24.1/share/go/src/strings/replace.go:380:10: undefined: stringFinder
       > /nix/store/cfjhl0kn7xc65466pha9fkrvigw3g72n-go-1.24.1/share/go/src/strings/replace.go:386:39: undefined: makeStringFinder
       > /nix/store/cfjhl0kn7xc65466pha9fkrvigw3g72n-go-1.24.1/share/go/src/strings/replace.go:390:10: undefined: Builder
       > /nix/store/cfjhl0kn7xc65466pha9fkrvigw3g72n-go-1.24.1/share/go/src/strings/replace.go:516:12: undefined: Count
       For full logs, run 'nix log /nix/store/5c0azcs6c77nkkilvb066vfrcx3shrja-ollama-0.6.0.drv'.
error: 1 dependencies of derivation '/nix/store/360ywrdx7hlvqvchk42q8af8d8w1mbsx-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/v6j5pq2n41yrcnk3gp39r8izr1y52inq-unit-ollama.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ymgxh6qzfv7l1lrqvfv9aq9ag4dqcidn-nixos-system-nixos-desktop-25.05.20250321.fbcdd2b.drv' failed to build
```

But other than that the rocm part builds.
