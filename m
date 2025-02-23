From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsLLVM.flite
Date: Sun, 23 Feb 2025 02:41:15 +0000
Message-ID: <384409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384409
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

1. Build `pkgsLLVM.flite`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

N/A

### Relevant log output
```console
flite> aarch64-unknown-linux-gnu-clang -g -O2 -Wall      -I../include  -c -o find_sts_main.o find_sts_main.c
flite> In file included from find_sts_main.c:47:
flite> In file included from ../include/cst_args.h:43:
flite> In file included from ../include/cst_features.h:44:
flite> In file included from ../include/cst_val.h:45:
flite> In file included from ../include/cst_error.h:43:
flite> In file included from /nix/store/lpgm57ds99k4czjnzxp2v344jm5wxrpl-glibc-aarch64-unknown-linux-gnu-2.40-66-dev/include/stdlib.h:1159:
flite> /nix/store/lpgm57ds99k4czjnzxp2v344jm5wxrpl-glibc-aarch64-unknown-linux-gnu-2.40-66-dev/include/bits/stdlib.h:38:54: error: pass_object_size attribute only applies to constant pointer arguments
flite>    38 |                  __fortify_clang_overload_arg (char *, __restrict, __resolved)))
flite>       |                                                                    ^
flite> /nix/store/lpgm57ds99k4czjnzxp2v344jm5wxrpl-glibc-aarch64-unknown-linux-gnu-2.40-66-dev/include/bits/stdlib.h:73:43: error: pass_object_size attribute only applies to constant pointer arguments
flite>    73 |                  __fortify_clang_overload_arg (char *, ,__buf),
flite>       |                                                         ^
flite> /nix/store/lpgm57ds99k4czjnzxp2v344jm5wxrpl-glibc-aarch64-unknown-linux-gnu-2.40-66-dev/include/bits/stdlib.h:91:55: error: pass_object_size attribute only applies to constant pointer arguments
flite>    91 | __NTH (wctomb (__fortify_clang_overload_arg (char *, ,__s), wchar_t __wchar))
flite>       |                                                       ^
flite> /nix/store/lpgm57ds99k4czjnzxp2v344jm5wxrpl-glibc-aarch64-unknown-linux-gnu-2.40-66-dev/include/bits/stdlib.h:129:71: error: pass_object_size attribute only applies to constant pointer arguments
flite>   129 | __NTH (mbstowcs (__fortify_clang_overload_arg (wchar_t *, __restrict, __dst),
flite>       |                                                                       ^
flite> /nix/store/lpgm57ds99k4czjnzxp2v344jm5wxrpl-glibc-aarch64-unknown-linux-gnu-2.40-66-dev/include/bits/stdlib.h:159:68: error: pass_object_size attribute only applies to constant pointer arguments
flite>   159 | __NTH (wcstombs (__fortify_clang_overload_arg (char *, __restrict, __dst),
flite>       |                                                                    ^
flite> 5 errors generated.
flite> make[1]: *** [<builtin>: find_sts_main.o] Error 1
flite> make: *** [config/common_make_rules:133: build/aarch64-linux-gnu/obj//.make_build_dirs] Error 2
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.15, NixOS, 25.05 (Warbler), 25.05.20250219.f0d609c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/s8jplygwghd8lazaa5rm8c6z32r5siyz-source`

### Notify maintainers

@getchoo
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
GitHub: https://github.com/NixOS/nixpkgs/issues/384409
