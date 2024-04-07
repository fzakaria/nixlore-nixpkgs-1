From: "ony" <ony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rocmPackages_5.rocblas
Date: Sun, 07 Apr 2024 20:02:13 +0000
Message-ID: <302412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302412
X-GitHub-Login: ony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Try override default setting `tensileLazyLib` and `tensileSepArch` both to `false` to follow work-around for RDNA 1 like in [Debian](https://salsa.debian.org/rocm-team/rocblas/-/blob/master/debian/rules?ref_type=heads#L24-25)
2. Observe failed attempt to copy into `/build/source/build/Tensile/library/Kernels.so-000-gfx1010.hsaco`

### Build log
```
  File "/build/source/tensile/lib/python3.11/site-packages/Tensile/Parallel.py", line 53, in pcallWithGlobalParamsMultiArg
    return f(*args)
           ^^^^^^^^
  File "/build/source/tensile/lib/python3.11/site-packages/Tensile/TensileCreateLibrary.py", line 322, in buildSourceCodeObjectFile
    shutil.copyfile(src, dst)
  File "/nix/store/yvhwsfbh4bc99vfvwpaa70m4yng4pvpz-python3-3.11.8/lib/python3.11/shutil.py", line 258, in copyfile
    with open(dst, 'wb') as fdst:
         ^^^^^^^^^^^^^^^
PermissionError: [Errno 13] Permission denied: '/build/source/build/Tensile/library/Kernels.so-000-gfx1010.hsaco'
```
### Additional context

This likely caused by symlinking to Nix store in https://github.com/NixOS/nixpkgs/blob/3feca970fedfb7a2ff3fcbf800aa46ebb0430f74/pkgs/development/rocm-modules/5/rocblas/default.nix#L152-L154

This might also make overriding `gpuTargets` a bit less effective as it being re-overridden again in those intermediate packages like `rocblas-tensile-gfx90` regardless of what original `rocblas` package have.

### Notify maintainers

From `teams.rocm.members`:
* @Madouura
* @Flakebi
* @mschwaig

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
zsh%  nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.22, NixOS, 23.11 (Tapir)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-21.11.334684.1158f346391"`
 - channels(mykola): `"nixpkgs-unstable-21.11pre310022.14b0f20fa1f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/302412
