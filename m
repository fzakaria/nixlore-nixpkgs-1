From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: magma
Date: Thu, 15 Aug 2024 19:43:41 +0000
Message-ID: <334940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334940
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`magma` tests link to `libgfortran.so.5`, however `libgfotran` is not explicitly included in `buildInputs` of `magma`.

This issue is normally hidden, because (for example) `openblas` links to `libgfotran.so` and so it is brought along as a transitive dependency of `blas`. However, `blasProvider` may not always be set to `openblas`. For example, `mkl` doesn't link to `libgfotran.so`. As a consequence, applying the following overlay
```nix
final: prev {
      blas = prev.blas.override { blasProvider = final.mkl; };
      lapack = prev.lapack.override { lapackProvider = final.mkl; };
}
```
and attempting to build `magma` results in the following errors:
```
auto-patchelf: 615 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libgfortran.so.5 wanted by /nix/store/hhw51v6kkmchpa6pfxmqfygbiy9lrg4r-magma-2.7.2-test/bin/testing_dgels3_gpu
error: auto-patchelf could not satisfy dependency libgfortran.so.5 wanted by /nix/store/hhw51v6kkmchpa6pfxmqfygbiy9lrg4r-magma-2.7.2-test/bin/testing_sgesv_gpu
error: auto-patchelf could not satisfy dependency libgfortran.so.5 wanted by /nix/store/hhw51v6kkmchpa6pfxmqfygbiy9lrg4r-magma-2.7.2-test/bin/testing_slaset_band
error: auto-patchelf could not satisfy dependency libgfortran.so.5 wanted by /nix/store/hhw51v6kkmchpa6pfxmqfygbiy9lrg4r-magma-2.7.2-test/bin/testing_cherk
error: auto-patchelf could not satisfy dependency libgfortran.so.5 wanted by /nix/store/hhw51v6kkmchpa6pfxmqfygbiy9lrg4r-magma-2.7.2-test/bin/testing_cgetrf
<snip>
error: auto-patchelf could not satisfy dependency libgfortran.so.5 wanted by /nix/store/hhw51v6kkmchpa6pfxmqfygbiy9lrg4r-magma-2.7.2-test/bin/testing_dsygvdx
error: auto-patchelf could not satisfy dependency libgfortran.so.5 wanted by /nix/store/hhw51v6kkmchpa6pfxmqfygbiy9lrg4r-magma-2.7.2-test/bin/testing_zdot
error: auto-patchelf could not satisfy dependency libgfortran.so.5 wanted by /nix/store/hhw51v6kkmchpa6pfxmqfygbiy9lrg4r-magma-2.7.2-test/bin/testing_cblas_c
error: auto-patchelf could not satisfy dependency libgfortran.so.5 wanted by /nix/store/hhw51v6kkmchpa6pfxmqfygbiy9lrg4r-magma-2.7.2-test/bin/testing_smdotc
error: auto-patchelf could not satisfy dependency libgfortran.so.5 wanted by /nix/store/hhw51v6kkmchpa6pfxmqfygbiy9lrg4r-magma-2.7.2-test/bin/testing_cheevd_gpu
error: auto-patchelf could not satisfy dependency libgfortran.so.5 wanted by /nix/store/hhw51v6kkmchpa6pfxmqfygbiy9lrg4r-magma-2.7.2-test/bin/testing_cgelqf_gpu
auto-patchelf failed to find all the required dependencies.
```
`magma` **does list** `gfortran` in its `nativeBuildInputs`, however `gfortran` actually refers to `gfortran-wrapper` that only includes the wrapped compiler binaries. If my understanding is correct, `libgfortran.so.5` is provided by `gfortran.cc.lib` instead.

### Notify maintainers

@ConnorBaker

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/334940
