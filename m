From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.cuda_cuobjdump: $out is empty
Date: Wed, 13 Dec 2023 02:09:59 +0000
Message-ID: <273321.c1853155830@nixpkgs.nixlore.dev>
In-Reply-To: <273321@nixpkgs.nixlore.dev>
References: <273321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273321#issuecomment-1853155830
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Log

```console
$ nix build --impure .#cudaPackages.cuda_cuobjdump --rebuild -L
cuda_cuobjdump> structuredAttrs is enabled
cuda_cuobjdump> Sourcing auto-add-opengl-runpath-hook
cuda_cuobjdump> Using autoAddOpenGLRunpathPhase
cuda_cuobjdump> Sourcing mark-for-cudatoolkit-root-hook
cuda_cuobjdump> Running phase: unpackPhase
cuda_cuobjdump> unpacking source archive /nix/store/yl7n57jvc7fhkp1vd5dd16g24ckklk4k-cuda_cuobjdump-linux-sbsa-11.8.86-archive.tar.xz
cuda_cuobjdump> source root is cuda_cuobjdump-linux-sbsa-11.8.86-archive
cuda_cuobjdump> setting SOURCE_DATE_EPOCH to timestamp 1661469480 of file cuda_cuobjdump-linux-sbsa-11.8.86-archive/LICENSE
cuda_cuobjdump> Running phase: patchPhase
cuda_cuobjdump> Running phase: updateAutotoolsGnuConfigScriptsPhase
cuda_cuobjdump> Running phase: configurePhase
cuda_cuobjdump> no configure script, doing nothing
cuda_cuobjdump> Running phase: installPhase
cuda_cuobjdump> Moving /nix/store/drddvyvxcvskb3hlw5zkiv2kqlkgcni0-cuda_cuobjdump-11.8.86/bin to /nix/store/33plfhxh75ydzvdnafh6ax3jfw1p18bf-cuda_cuobjdump-11.8.86-binrunHook/bin
cuda_cuobjdump> Running phase: fixupPhase
cuda_cuobjdump> shrinking RPATHs of ELF executables and libraries in /nix/store/33plfhxh75ydzvdnafh6ax3jfw1p18bf-cuda_cuobjdump-11.8.86-bin
cuda_cuobjdump> checking for references to /build/ in /nix/store/33plfhxh75ydzvdnafh6ax3jfw1p18bf-cuda_cuobjdump-11.8.86-bin...
cuda_cuobjdump> patching script interpreter paths in /nix/store/33plfhxh75ydzvdnafh6ax3jfw1p18bf-cuda_cuobjdump-11.8.86-bin
cuda_cuobjdump> shrinking RPATHs of ELF executables and libraries in /nix/store/drddvyvxcvskb3hlw5zkiv2kqlkgcni0-cuda_cuobjdump-11.8.86
cuda_cuobjdump> checking for references to /build/ in /nix/store/drddvyvxcvskb3hlw5zkiv2kqlkgcni0-cuda_cuobjdump-11.8.86...
cuda_cuobjdump> patching script interpreter paths in /nix/store/drddvyvxcvskb3hlw5zkiv2kqlkgcni0-cuda_cuobjdump-11.8.86
cuda_cuobjdump> automatically fixing dependencies for ELF files
cuda_cuobjdump> {'append_rpaths': [PosixPath('$ORIGIN')],
cuda_cuobjdump>  'extra_args': [],
cuda_cuobjdump>  'ignore_missing': ['libcuda.so', 'libcuda.so.*'],
cuda_cuobjdump>  'libs': [PosixPath('/nix/store/7rdjddmkrrm2qbzscwa7fyqdx6iz35x4-gcc-12.3.0-lib/lib'),
cuda_cuobjdump>           PosixPath('/nix/store/7rdjddmkrrm2qbzscwa7fyqdx6iz35x4-gcc-12.3.0-lib/lib')],
cuda_cuobjdump>  'paths': [PosixPath('/nix/store/33plfhxh75ydzvdnafh6ax3jfw1p18bf-cuda_cuobjdump-11.8.86-bin'),
cuda_cuobjdump>            PosixPath('/nix/store/drddvyvxcvskb3hlw5zkiv2kqlkgcni0-cuda_cuobjdump-11.8.86')],
cuda_cuobjdump>  'recursive': True,
cuda_cuobjdump>  'runtime_dependencies': []}
cuda_cuobjdump> auto-patchelf: 0 dependencies could not be satisfied
cuda_cuobjdump> Running phase: postPatchelf
cuda_cuobjdump> /nix/store/33plfhxh75ydzvdnafh6ax3jfw1p18bf-cuda_cuobjdump-11.8.86-bin/nix-support:
cuda_cuobjdump> include-in-cudatoolkit-root: File exists
```

The clue is in this log line

```console
cuda_cuobjdump> Moving /nix/store/drddvyvxcvskb3hlw5zkiv2kqlkgcni0-cuda_cuobjdump-11.8.86/bin to /nix/store/33plfhxh75ydzvdnafh6ax3jfw1p18bf-cuda_cuobjdump-11.8.86-binrunHook/bin
```

Odd that we'd be copying something to a derivation ending in `binrunHook`, right? Let's investigate further.

`cuda_cuobjdump` is one of the CUDA redistributables, so I know it's built by the manifest builder. Looking it over, we can see the relevant portion of the `installPhase`:

https://github.com/NixOS/nixpkgs/blob/8ee593f8d9243f5e62947d66781d5f233fe87179/pkgs/development/cuda-modules/generic-builders/manifest.nix#L185-L195

Well, that looks about right, but what is it actually rendered as when building?

```console
$ nix eval --impure .#cudaPackages.cuda_cuobjdump.installPhase --raw
runHook preInstall
mkdir -p "$out"
mv * "$out"
moveToOutput "bin" "$bin"runHook postInstall
```

Uh oh.

Yeah, that's right -- we're missing a newline character! Turns out using the multiline string literal doesn't mean we get a leading newline character (which makes sense given that we concatenate them everywhere and we're not drowning in empty lines).

With just a small patch

```suggestion
      # Create the primary output, out, and move the other outputs into it.
      + ''
        mkdir -p "$out"
        mv * "$out"
      ''
      # Move the outputs into their respective outputs.
      + strings.concatMapStringsSep "\n" mkMoveToOutputCommand (builtins.tail finalAttrs.outputs)
      + "\n"
      # Post-install hook
      + ''
        runHook postInstall
      '';
```

Our `installPhase` is what we would expect:

```console
$ nix eval --impure .#cudaPackages.cuda_cuobjdump.installPhase --raw
warning: Git tree '/root/nixpkgs' is dirty
runHook preInstall
mkdir -p "$out"
mv * "$out"
moveToOutput "bin" "$bin"
runHook postInstall
```

And the resulting build contains our binaries!

```console
$ nix build --impure .#cudaPackages.cuda_cuobjdump
$ ls -laR ./result/
./result/:
total 71348
dr-xr-xr-x     4 root root       4096 Jan  1  1970 .
drwxrwxr-t 21854 root nixbld 72974336 Dec 13 03:27 ..
dr-xr-xr-x     2 root root       4096 Jan  1  1970 bin
-r--r--r--   347 root root      61498 Jan  1  1970 LICENSE
dr-xr-xr-x     2 root root       4096 Jan  1  1970 nix-support

./result/bin:
total 12
dr-xr-xr-x 2 root root 4096 Jan  1  1970 .
dr-xr-xr-x 4 root root 4096 Jan  1  1970 ..
lrwxrwxrwx 2 root root   84 Jan  1  1970 cuobjdump -> /nix/store/8y7rlirnvbry185g8iglwp7gxhhhrx09-cuda_cuobjdump-11.8.86-bin/bin/cuobjdump

./result/nix-support:
total 12
dr-xr-xr-x 2 root root 4096 Jan  1  1970 .
dr-xr-xr-x 4 root root 4096 Jan  1  1970 ..
-r--r--r-- 5 root root   19 Jan  1  1970 include-in-cudatoolkit-root
```

More generally, the problem likely caused the last, non-`out`, output to disappear.
