From: "kossLAN" <kossLAN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ctranslate2
Date: Mon, 17 Mar 2025 00:33:10 +0000
Message-ID: <390540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390540
X-GitHub-Login: kossLAN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Build ctranslate with, withCUDA and withCuDNN set to true, and observe build error.

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: builder for '/nix/store/7fngrrc7hy8yskq52r1qbqsvwsd4r8zb-ctranslate2-4.5.0.drv' failed with exit code 2;
       last 25 log lines:
       >   /build/source/build/CMakeFiles/ctranslate2.dir/src/ops/awq/./ctranslate2_generated_gemm_gpu.cu.o
       >
       > 
       > make[2]: *** [CMakeFiles/ctranslate2.dir/build.make:224: CMakeFiles/ctranslate2.dir/src/ops/awq/ctranslate2_generated_gemm_gpu.cu.o] Error 1
       > make[2]: *** [CMakeFiles/ctranslate2.dir/build.make:133: CMakeFiles/ctranslate2.dir/src/ops/ctranslate2_generated_gather_gpu.cu.o] Error 1
       > CMake Error at ctranslate2_generated_gemv_gpu.cu.o.Release.cmake:220 (message):
       >   Error generating
       >   /build/source/build/CMakeFiles/ctranslate2.dir/src/ops/awq/./ctranslate2_generated_gemv_gpu.cu.o
       >
       > 
       > make[2]: *** [CMakeFiles/ctranslate2.dir/build.make:231: CMakeFiles/ctranslate2.dir/src/ops/awq/ctranslate2_generated_gemv_gpu.cu.o] Error 1
       > CMake Error at ctranslate2_generated_gumbel_max_gpu.cu.o.Release.cmake:220 (message):
       >   Error generating
       >   /build/source/build/CMakeFiles/ctranslate2.dir/src/ops/./ctranslate2_generated_gumbel_max_gpu.cu.o
       >
       > 
       > make[2]: *** [CMakeFiles/ctranslate2.dir/build.make:140: CMakeFiles/ctranslate2.dir/src/ops/ctranslate2_generated_gumbel_max_gpu.cu.o] Error 1
       > CMake Error at ctranslate2_generated_concat_split_slide_gpu.cu.o.Release.cmake:220 (message):
       >   Error generating
       >   /build/source/build/CMakeFiles/ctranslate2.dir/src/ops/./ctranslate2_generated_concat_split_slide_gpu.cu.o
       >
       > 
       > make[2]: *** [CMakeFiles/ctranslate2.dir/build.make:105: CMakeFiles/ctranslate2.dir/src/ops/ctranslate2_generated_concat_split_slide_gpu.cu.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:390: CMakeFiles/ctranslate2.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
       For full logs, run 'nix log /nix/store/7fngrrc7hy8yskq52r1qbqsvwsd4r8zb-ctranslate2-4.5.0.drv'.
```

### Additional context

This issue doesn't exist on stable (24.11) only unstable, just documenting this here in hopes for a future fix.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.4, NixOS, 25.05 (Warbler), 25.05.20250226.5135c59`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/vdyq3cl640n39sclkc8br4xgd09fdj2w-source`

### Notify maintainers

@mweinelt @misuzu 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/390540
