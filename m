From: "PapayaJackal" <PapayaJackal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openai-whisper-cpp: performance regression after upgrade to 24.11
Date: Thu, 21 Nov 2024 01:37:10 +0000
Message-ID: <357736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357736
X-GitHub-Login: PapayaJackal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

I recently upgraded one of my systems from version 24.05 to the 24.11 release preview and noticed a significant slowdown in the performance of the openai-whisper-cpp package. Upon reviewing the logs, it appears that the package is no longer detecting the available extensions on my CPU:
```
system_info: n_threads = 6 / 6 | AVX = 0 | AVX2 = 0 | AVX512 = 0 | FMA = 0 | NEON = 0 | ARM_FMA = 0 | METAL = 0 | F16C = 0 | FP16_VA = 0 | WASM_SIMD = 0 | BLAS = 0 | SSE3 = 0 | SSSE3 = 0 | VSX = 0 | CUDA = 0 | COREML = 0 | OPENVINO = 0 | CANN = 0
```
I attempted to override the package to the latest upstream version (1.7.2), but unfortunately, that did not resolve the issue. I also looked into the package history in nixpkgs to identify any changes between versions 24.05 and 24.11 that might explain this regression, but I didn’t find anything conclusive.

After a quick review of the Makefile in the upstream source code, I considered that the CXX_FLAGS might be a factor, even though it seems that whisper-cpp performs detection at runtime. I ran `resolve-march-native` and recompiled the package with `NIX_CFLAGS_COMPILE` and `NIX_CXXFLAGS_COMPILE` set to match my CPU, and the extensions are now being detected correctly.

While this workaround works for me at the moment, I believe it may require someone with more expertise in Nix to implement a more permanent solution.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Run `openai-whisper-bench` and observe the `system_info` log line.

## Expected behavior

I would expect the CPU's extensions to be detected and utilized effectively.

## Screenshots

## Additional context

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.7, NixOS, 24.11 (Vicuna), 24.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/idq1bmwwy9rlkc21hccvx42wlwpxsx1f-source`

## Notify maintainers

@dit7ya @hughobrien

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/357736
