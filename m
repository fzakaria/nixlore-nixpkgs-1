From: "chpatrick" <chpatrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: torch with rocmSupport
Date: Sun, 17 Dec 2023 14:01:53 +0000
Message-ID: <274988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274988
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Build `pytorch.override { cudaSupport = false; rocmSupport = true; }`

### Build log
```
In file included from /nix/store/zxpzrjd0h4yp9h41haj4pw51j1pas931-magma-2.7.1/include/magma_copy.h:12,
                 from /nix/store/zxpzrjd0h4yp9h41haj4pw51j1pas931-magma-2.7.1/include/magmablas.h:12,
                 from /nix/store/zxpzrjd0h4yp9h41haj4pw51j1pas931-magma-2.7.1/include/magma_v2.h:22,
                 from /build/source/aten/src/ATen/hip/detail/HIPHooks.cpp:26:
/nix/store/zxpzrjd0h4yp9h41haj4pw51j1pas931-magma-2.7.1/include/magma_types.h:71:14: fatal error: cuda.h: No such file or directory
   71 |     #include <cuda.h>    // for CUDA_VERSION
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

@teh @thoughtpolice @tscholak

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.63, NixOS, 23.05 (Stoat), 23.05.git.d2e4de20988`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
 - channels(chpatrick): `""`
 - channels(root): `""`
 - nixpkgs: `...`
 - ```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/274988
