From: "CHN-beta" <CHN-beta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312Packages.jaxlib with cudaSupport
Date: Sat, 09 Nov 2024 03:39:07 +0000
Message-ID: <354676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354676
X-GitHub-Login: CHN-beta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. enable `cudaSupport`
2. build `python312Packages.jaxlib`, and one of its dependency `bazel-build-jaxlib-0.4.28` will fail

### Build log
```
ERROR: /build/output/external/xla/xla/stream_executor/gpu/BUILD:476:19: Compiling xla/stream_executor/gpu/redzone_allocator_kernel_cuda.cc failed: (Exit 2): crosstool_wrapper_driver_is_not_gcc failed: error executing command (from target @xla//xla/stream_executor/gpu:redzone_allocator_kernel_cuda) external/local_config_cuda/crosstool/clang/bin/crosstool_wrapper_driver_is_not_gcc -MD -MF ... (remaining 241 arguments skipped)
/build/output/execroot/__main__/external/local_config_cuda/crosstool/clang/bin/crosstool_wrapper_driver_is_not_gcc:225: SyntaxWarning: invalid escape sequence '\.'
re.search('\.cpp$|\.cc$|\.c$|\.cxx$|\.C$', f)]
/nix/store/a0baikxnsll6720kb58bms2lzy6vhb7k-gcc-13.3.0/lib/gcc/x86_64-unknown-linux-gnu/13.3.0/include/cmpccxaddintrin.h(63): error: identifier "__builtin_ia32_cmpccxadd" is undefined
return __builtin_ia32_cmpccxadd (__A, __B, __C, __D);
^

/nix/store/a0baikxnsll6720kb58bms2lzy6vhb7k-gcc-13.3.0/lib/gcc/x86_64-unknown-linux-gnu/13.3.0/include/cmpccxaddintrin.h(71): error: identifier "__builtin_ia32_cmpccxadd64" is undefined
return __builtin_ia32_cmpccxadd64 (__A, __B, __C, __D);
^

/nix/store/a0baikxnsll6720kb58bms2lzy6vhb7k-gcc-13.3.0/lib/gcc/x86_64-unknown-linux-gnu/13.3.0/include/amxtileintrin.h(42): error: identifier "__builtin_ia32_ldtilecfg" is undefined
__builtin_ia32_ldtilecfg (__config);
^

/nix/store/a0baikxnsll6720kb58bms2lzy6vhb7k-gcc-13.3.0/lib/gcc/x86_64-unknown-linux-gnu/13.3.0/include/amxtileintrin.h(49): error: identifier "__builtin_ia32_sttilecfg" is undefined
__builtin_ia32_sttilecfg (__config);
^

external/com_google_absl/absl/status/status.h(796): warning #2810-D: ignoring return value type with "nodiscard" attribute
*this = std::move(new_status);
^

Remark: The warnings can be suppressed with "-diag-suppress <warning-number>"

external/com_google_absl/absl/status/internal/statusor_internal.h(240): warning #2810-D: ignoring return value type with "nodiscard" attribute
status_ = OkStatus();
^

external/com_google_absl/absl/status/internal/statusor_internal.h(247): warning #2810-D: ignoring return value type with "nodiscard" attribute
status_ = static_cast<absl::Status>(std::forward<U>(v));
^

4 errors detected in the compilation of "external/xla/xla/stream_executor/gpu/redzone_allocator_kernel_cuda.cc".
```
Full log see here: https://bpa.st/NM5A

### Notify maintainers

@ndl

### Metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.11.2-cachyos, NixOS, 24.11 (Vicuna), 24.11`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.18.8`
- nixpkgs: `/nix/store/kj4zzhy7awmx3sfixlydihmgs6904xjx-source`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354676
