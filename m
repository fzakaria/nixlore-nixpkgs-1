From: "julius-boettger" <julius-boettger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsStatic.vulkan-loader
Date: Sat, 17 May 2025 17:41:23 +0000
Message-ID: <408066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408066
X-GitHub-Login: julius-boettger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

`nix build nixpkgs#pkgsStatic.vulkan-loader` on `x86_64` NixOS

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: builder for '/nix/store/4fhv92ghv8lriam6dj6290n57kkljvdm-vulkan-loader-static-x86_64-unknown-linux-musl-1.3.296.0.drv' failed with exit code 2;
       last 25 log lines:
       > cmake: enabled parallel building
       > cmake: enabled parallel installing
       > Running phase: buildPhase
       > build flags: -j20 SHELL=/nix/store/mc4485g4apaqzjx59dsmqscls1zc3p2w-bash-5.2p37/bin/bash
       > [ 53%] Building C object loader/CMakeFiles/vulkan.dir/gpa_helper.c.o
       > [ 53%] Building C object loader/CMakeFiles/vulkan.dir/trampoline.c.o
       > [ 53%] Building C object loader/CMakeFiles/vulkan.dir/loader.c.o
       > [ 46%] Building C object loader/CMakeFiles/vulkan.dir/loader_environment.c.o
       > [ 53%] Building C object loader/CMakeFiles/vulkan.dir/debug_utils.c.o
       > [ 40%] Building C object loader/CMakeFiles/vulkan.dir/cJSON.c.o
       > [ 53%] Building C object loader/CMakeFiles/vulkan.dir/extension_manual.c.o
       > [ 40%] Building C object loader/CMakeFiles/vulkan.dir/allocation.c.o
       > [ 60%] Building C object loader/CMakeFiles/vulkan.dir/log.c.o
       > [ 66%] Building C object loader/CMakeFiles/vulkan.dir/unknown_function_handling.c.o
       > [ 73%] Building C object loader/CMakeFiles/vulkan.dir/loader_linux.c.o
       > [ 86%] Building C object loader/CMakeFiles/vulkan.dir/terminator.c.o
       > [ 86%] Building C object loader/CMakeFiles/vulkan.dir/settings.c.o
       > [ 93%] Building C object loader/CMakeFiles/vulkan.dir/wsi.c.o
       > [100%] Linking C shared library libvulkan.so
       > /nix/store/fxm3909xq6hzn26dl795y0jl8l4rwjfd-x86_64-unknown-linux-musl-binutils-2.43.1/bin/x86_64-unknown-linux-musl-ld: /nix/store/qra7xmdpgp9d2b6lx6yffgla9f8gs92i-x86_64-unknown-linux-musl-gcc-13.3.0/lib/gcc/x86_64-unknown-linux-musl/13.3.0/crtbeginT.o: relocation R_X86_64_32 against hidden symbol `__TMC_END__' can not be used when making a shared object
       > /nix/store/fxm3909xq6hzn26dl795y0jl8l4rwjfd-x86_64-unknown-linux-musl-binutils-2.43.1/bin/x86_64-unknown-linux-musl-ld: failed to set dynamic section sizes: bad value
       > collect2: error: ld returned 1 exit status
       > make[2]: *** [loader/CMakeFiles/vulkan.dir/build.make:305: loader/libvulkan.so.1.3.296] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:116: loader/CMakeFiles/vulkan.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
       For full logs, run 'nix log /nix/store/4fhv92ghv8lriam6dj6290n57kkljvdm-vulkan-loader-static-x86_64-unknown-linux-musl-1.3.296.0.drv'.
```

### Additional context

I am not sure if I searched / interpreted Hydra correctly, but I did not find the static version of this package.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.6, NixOS, 24.11 (Vicuna), 24.11.20250514.5d73626`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `""`
 - nixpkgs: `/nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source`

### Notify maintainers

@Ralith 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/408066
