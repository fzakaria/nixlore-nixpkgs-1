From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Tue, 24 Dec 2024 22:26:28 +0000
Message-ID: <367695.c2561474616@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2561474616
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@henryrgithub Your test flake is using non-rocm torch which is broken in master with the same error.

```
$ nix build github:nixos/nixpkgs/master#python3Packages.torch
error: build of '/nix/store/40cl85gc0qvrby080zn1wcwi86hgqm9s-triton-llvm-19.1.0-rc1.drv' failed: builder for '/nix/store/40cl85gc0qvrby080zn1wcwi86hgqm9s-triton-llvm-19.1.0-rc1.drv' failed with exit code 1;
       > Failed Tests (2):
       >   MLIR :: Dialect/SPIRV/IR/availability.mlir
       >   MLIR :: Dialect/SPIRV/IR/target-env.mlir
       >
       >
       > Testing Time: 59.50s
       >
       > Total Discovered Tests: 62430
       >   Skipped          :   336 (0.54%)
       >   Unsupported      : 23826 (38.16%)
       >   Passed           : 38198 (61.19%)
       >   Expectedly Failed:    68 (0.11%)
       >   Failed           :     2 (0.00%)
       > FAILED: CMakeFiles/check-all /build/source/llvm/build/CMakeFiles/check-all
```

If you use `torchWithRocm` it should succeed on this PR branch because I turned off the test phase in the triton-llvm it depends on. Don't know why it's failing.
https://github.com/NixOS/nixpkgs/blob/c05b8cbfcb57c14f40cfd893b43155b0ccff2fbf/pkgs/development/rocm-modules/6/default.nix#L568

Recommend updating inputs before starting a build of torchWithRocm, just fixed some issues.
