From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] cudaPackages: enable cross-compilation (take two)
Date: Tue, 16 Jan 2024 15:51:34 +0000
Message-ID: <279952.c1894021836@nixpkgs.nixlore.dev>
In-Reply-To: <279952@nixpkgs.nixlore.dev>
References: <279952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279952#issuecomment-1894021836
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yannham I just rebased and force-pushed. Would you mind taking a look at this? Looks like `autoPatchelf` isn't correctly ignoring things specified as overrides. Any ideas if it's because the `autoPatchelf` setup hook is coming from a different instance of `nixpkgs` (`buildPackages` I think since it needs to run on the machine hosting the build during the build)?

Target a Jetson build (cross-compiling from `x86_64-linux` to `aarch64-linux`)

```console
$ cat ~/.config/nixpkgs/config.nix 
{
  allowUnfree = true;
  allowBroken = false;
  cudaSupport = true;
  cudaCapabilities = ["8.7"];
}
```

with

```console
$ nom build --impure .#legacyPackages.x86_64-linux.pkgsCross.aarch64-multiplatform.cudaPackages.cuda_compat
warning: Git tree '/home/connorbaker/nixpkgs' is dirty
this derivation will be built:
  /nix/store/3mkllbijmvh7dk7xv0qx20ms36hdihv2-cuda_compat-aarch64-unknown-linux-gnu-11.8.31339915.drv
cuda_compat-aarch64-unknown-linux-gnu> building '/nix/store/3mkllbijmvh7dk7xv0qx20ms36hdihv2-cuda_compat-aarch64-unknown-linux-gnu-11.8.31339915.drv' on 'ssh-ng://nix@nixos-build01'
copying 0 paths
cuda_compat-aarch64-unknown-linux-gnu> building '/nix/store/3mkllbijmvh7dk7xv0qx20ms36hdihv2-cuda_compat-aarch64-unknown-linux-gnu-11.8.31339915.drv'
cuda_compat-aarch64-unknown-linux-gnu> structuredAttrs is enabled
cuda_compat-aarch64-unknown-linux-gnu> Sourcing auto-add-opengl-runpath-hook
cuda_compat-aarch64-unknown-linux-gnu> Using autoAddOpenGLRunpathPhase
cuda_compat-aarch64-unknown-linux-gnu> Sourcing mark-for-cudatoolkit-root-hook
cuda_compat-aarch64-unknown-linux-gnu> Running phase: unpackPhase
cuda_compat-aarch64-unknown-linux-gnu> unpacking source archive /nix/store/16c7v9bpq3pbh4436vdawvm34bl6knfy-cuda_compat-linux-aarch64-11.8.31339915-archive.tar.xz
cuda_compat-aarch64-unknown-linux-gnu> source root is cuda_compat-linux-aarch64-11.8.31339915-archive
cuda_compat-aarch64-unknown-linux-gnu> setting SOURCE_DATE_EPOCH to timestamp 1661581251 of file cuda_compat-linux-aarch64-11.8.31339915-archive/LICENSE
cuda_compat-aarch64-unknown-linux-gnu> Running phase: patchPhase
cuda_compat-aarch64-unknown-linux-gnu> Running phase: updateAutotoolsGnuConfigScriptsPhase
cuda_compat-aarch64-unknown-linux-gnu> Running phase: updateAutotoolsGnuConfigScriptsPhase
cuda_compat-aarch64-unknown-linux-gnu> Running phase: configurePhase
cuda_compat-aarch64-unknown-linux-gnu> no configure script, doing nothing
cuda_compat-aarch64-unknown-linux-gnu> Running phase: installPhase
cuda_compat-aarch64-unknown-linux-gnu> Running phase: fixupPhase
cuda_compat-aarch64-unknown-linux-gnu> shrinking RPATHs of ELF executables and libraries in /nix/store/ikw387y48r90fbfnfvvqr9pzk8x0nbw0-cuda_compat-aarch64-unknown-linux-gnu-11.8.31339915
cuda_compat-aarch64-unknown-linux-gnu> shrinking /nix/store/ikw387y48r90fbfnfvvqr9pzk8x0nbw0-cuda_compat-aarch64-unknown-linux-gnu-11.8.31339915/compat/libnvidia-ptxjitcompiler.so
cuda_compat-aarch64-unknown-linux-gnu> shrinking /nix/store/ikw387y48r90fbfnfvvqr9pzk8x0nbw0-cuda_compat-aarch64-unknown-linux-gnu-11.8.31339915/compat/libnvidia-nvvm.so
cuda_compat-aarch64-unknown-linux-gnu> shrinking /nix/store/ikw387y48r90fbfnfvvqr9pzk8x0nbw0-cuda_compat-aarch64-unknown-linux-gnu-11.8.31339915/compat/libcuda.so.1.1
cuda_compat-aarch64-unknown-linux-gnu> checking for references to /build/ in /nix/store/ikw387y48r90fbfnfvvqr9pzk8x0nbw0-cuda_compat-aarch64-unknown-linux-gnu-11.8.31339915...
cuda_compat-aarch64-unknown-linux-gnu> patching script interpreter paths in /nix/store/ikw387y48r90fbfnfvvqr9pzk8x0nbw0-cuda_compat-aarch64-unknown-linux-gnu-11.8.31339915
cuda_compat-aarch64-unknown-linux-gnu> automatically fixing dependencies for ELF files
cuda_compat-aarch64-unknown-linux-gnu> {'append_rpaths': [PosixPath('$ORIGIN')],
cuda_compat-aarch64-unknown-linux-gnu>  'extra_args': [],
cuda_compat-aarch64-unknown-linux-gnu>  'ignore_missing': ['libcuda.so.1.1 libnvrm_gpu.so libnvrm_mem.so '
cuda_compat-aarch64-unknown-linux-gnu>                     'libnvdla_runtime.so'],
cuda_compat-aarch64-unknown-linux-gnu>  'libs': [PosixPath('/nix/store/yzflgl9pbqkmj54f5xqsxj3xy4rqi2mr-aarch64-unknown-linux-gnu-gcc-13.2.0-lib/lib')],
cuda_compat-aarch64-unknown-linux-gnu>  'paths': [PosixPath('/nix/store/ikw387y48r90fbfnfvvqr9pzk8x0nbw0-cuda_compat-aarch64-unknown-linux-gnu-11.8.31339915')],
cuda_compat-aarch64-unknown-linux-gnu>  'recursive': True,
cuda_compat-aarch64-unknown-linux-gnu>  'runtime_dependencies': []}
cuda_compat-aarch64-unknown-linux-gnu> searching for dependencies of /nix/store/ikw387y48r90fbfnfvvqr9pzk8x0nbw0-cuda_compat-aarch64-unknown-linux-gnu-11.8.31339915/compat/libnvidia-ptxjitcompiler.so
cuda_compat-aarch64-unknown-linux-gnu> setting RPATH to: $ORIGIN
cuda_compat-aarch64-unknown-linux-gnu> searching for dependencies of /nix/store/ikw387y48r90fbfnfvvqr9pzk8x0nbw0-cuda_compat-aarch64-unknown-linux-gnu-11.8.31339915/compat/libnvidia-nvvm.so
cuda_compat-aarch64-unknown-linux-gnu> setting RPATH to: $ORIGIN
cuda_compat-aarch64-unknown-linux-gnu> searching for dependencies of /nix/store/ikw387y48r90fbfnfvvqr9pzk8x0nbw0-cuda_compat-aarch64-unknown-linux-gnu-11.8.31339915/compat/libcuda.so.1.1
cuda_compat-aarch64-unknown-linux-gnu>     libnvrm_gpu.so -> not found!
cuda_compat-aarch64-unknown-linux-gnu>     libnvrm_mem.so -> not found!
cuda_compat-aarch64-unknown-linux-gnu> setting RPATH to: $ORIGIN
cuda_compat-aarch64-unknown-linux-gnu> auto-patchelf: 2 dependencies could not be satisfied
cuda_compat-aarch64-unknown-linux-gnu> error: auto-patchelf could not satisfy dependency libnvrm_gpu.so wanted by /nix/store/ikw387y48r90fbfnfvvqr9pzk8x0nbw0-cuda_compat-aarch64-unknown-linux-gnu-11.8.31339915/compat/libcuda.so.1.1
cuda_compat-aarch64-unknown-linux-gnu> error: auto-patchelf could not satisfy dependency libnvrm_mem.so wanted by /nix/store/ikw387y48r90fbfnfvvqr9pzk8x0nbw0-cuda_compat-aarch64-unknown-linux-gnu-11.8.31339915/compat/libcuda.so.1.1
cuda_compat-aarch64-unknown-linux-gnu> auto-patchelf failed to find all the required dependencies.
cuda_compat-aarch64-unknown-linux-gnu> Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
cuda_compat-aarch64-unknown-linux-gnu> /nix/store/y81zm0dylgal3f1v0hk65ld1qn2n56mv-stdenv-linux/setup: line 74: pop_var_context: head of shell_variables not a function context
cuda_compat-aarch64-unknown-linux-gnu> /nix/store/y81zm0dylgal3f1v0hk65ld1qn2n56mv-stdenv-linux/setup: line 1454: pop_var_context: head of shell_variables not a function context
cuda_compat-aarch64-unknown-linux-gnu> /nix/store/y81zm0dylgal3f1v0hk65ld1qn2n56mv-stdenv-linux/setup: line 1557: pop_var_context: head of shell_variables not a function context
error: build of '/nix/store/3mkllbijmvh7dk7xv0qx20ms36hdihv2-cuda_compat-aarch64-unknown-linux-gnu-11.8.31339915.drv' on 'ssh-ng://nix@nixos-build01' failed: builder for '/nix/store/3mkllbijmvh7dk7xv0qx20ms36hdihv2-cuda_compat-aarch64-unknown-linux-gnu-11.8.31339915.drv' failed with exit code 1;
       last 10 log lines:
       >     libnvrm_mem.so -> not found!
       > setting RPATH to: $ORIGIN
       > auto-patchelf: 2 dependencies could not be satisfied
       > error: auto-patchelf could not satisfy dependency libnvrm_gpu.so wanted by /nix/store/ikw387y48r90fbfnfvvqr9pzk8x0nbw0-cuda_compat-aarch64-unknown-linux-gnu-11.8.31339915/compat/libcuda.so.1.1
       > error: auto-patchelf could not satisfy dependency libnvrm_mem.so wanted by /nix/store/ikw387y48r90fbfnfvvqr9pzk8x0nbw0-cuda_compat-aarch64-unknown-linux-gnu-11.8.31339915/compat/libcuda.so.1.1
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
       > /nix/store/y81zm0dylgal3f1v0hk65ld1qn2n56mv-stdenv-linux/setup: line 74: pop_var_context: head of shell_variables not a function context
       > /nix/store/y81zm0dylgal3f1v0hk65ld1qn2n56mv-stdenv-linux/setup: line 1454: pop_var_context: head of shell_variables not a function context
       > /nix/store/y81zm0dylgal3f1v0hk65ld1qn2n56mv-stdenv-linux/setup: line 1557: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/3mkllbijmvh7dk7xv0qx20ms36hdihv2-cuda_compat-aarch64-unknown-linux-gnu-11.8.31339915.drv'.
┏━ 1 Errors: 
┃ error: build of '/nix/store/3mkllbijmvh7dk7xv0qx20ms36hdihv2-cuda_compat-aarch64-unknown-linux-gnu-11.8.31339915.drv' on 'ssh-ng://n…
┃        last 10 log lines:
┃        >     libnvrm_mem.so -> not found!
┃        > setting RPATH to: $ORIGIN
┃        > auto-patchelf: 2 dependencies could not be satisfied
┃        > error: auto-patchelf could not satisfy dependency libnvrm_gpu.so wanted by /nix/store/ikw387y48r90fbfnfvvqr9pzk8x0nbw0-cuda…
┃        > error: auto-patchelf could not satisfy dependency libnvrm_mem.so wanted by /nix/store/ikw387y48r90fbfnfvvqr9pzk8x0nbw0-cuda…
┃        > auto-patchelf failed to find all the required dependencies.
┃        > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
┃        > /nix/store/y81zm0dylgal3f1v0hk65ld1qn2n56mv-stdenv-linux/setup: line 74: pop_var_context: head of shell_variables not a fun…
┃        > /nix/store/y81zm0dylgal3f1v0hk65ld1qn2n56mv-stdenv-linux/setup: line 1454: pop_var_context: head of shell_variables not a f…
┃        > /nix/store/y81zm0dylgal3f1v0hk65ld1qn2n56mv-stdenv-linux/setup: line 1557: pop_var_context: head of shell_variables not a f…
┃        For full logs, run 'nix log /nix/store/3mkllbijmvh7dk7xv0qx20ms36hdihv2-cuda_compat-aarch64-unknown-linux-gnu-11.8.31339915.d…
┣━ Dependency Graph:
┃ ⚠ cuda_compat-aarch64-unknown-linux-gnu-11.8.31339915 failed with exit code 1 after ⏱ 0s in fixupPhase
┣━━━                                                     
┗━ ∑ ⚠ Exited after 1 build failures at 15:47:14 after 3s
```
