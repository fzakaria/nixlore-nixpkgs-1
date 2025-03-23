From: "volfyd" <volfyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Sun, 23 Mar 2025 22:52:28 +0000
Message-ID: <367695.c2746524976@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2746524976
X-GitHub-Login: volfyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to build vllm (which is broken for other reasons) and I decided to try and get it to build on this branch. I think I'm getting an error related to this branch (occurs before the original vllm error).

I'm getting some errors related to triton. This patchset includes triton 3.2.0. Here is the command and error.

Command:
```
cd nixpkgs
git checkout rocm-update
NIXPKGS_ALLOW_BROKEN=1 NIXPKGS_ALLOW_UNFREE=1 nix run --impure --expr 'with (import ./. { config.rocmSupport = true; overlays = [ ( _: prev: { rocmPackages_6 = prev.rocmPackages_6.gfx1100; }) ]; }); vllm.override { rocmSupport = true; cudaSupport = false; }' -L --show-trace --keep-going
```

Error:
```
error: builder for '/nix/store/cai9dyp4ryysq6xvgfi4x2xyqcqz8six-python3.12-xgrammar-0.1.14.drv' failed with exit code 1;
       last 25 log lines:
       > shrinking RPATHs of ELF executables and libraries in /nix/store/0ahbaww57hy0ab4ha0p7i0k2lbiafkk1-python3.12-xgrammar-0.1.14
       > shrinking /nix/store/0ahbaww57hy0ab4ha0p7i0k2lbiafkk1-python3.12-xgrammar-0.1.14/lib/python3.12/site-packages/xgrammar/xgrammar_bindings.cpython-312-x86_64-linux-gnu.so
       > checking for references to /build/ in /nix/store/0ahbaww57hy0ab4ha0p7i0k2lbiafkk1-python3.12-xgrammar-0.1.14...
       > patching script interpreter paths in /nix/store/0ahbaww57hy0ab4ha0p7i0k2lbiafkk1-python3.12-xgrammar-0.1.14
       > stripping (with command strip and flags -S -p) in  /nix/store/0ahbaww57hy0ab4ha0p7i0k2lbiafkk1-python3.12-xgrammar-0.1.14/lib
       > shrinking RPATHs of ELF executables and libraries in /nix/store/k5fjvcdwpl9raf5py1x7kx53pb467rpg-python3.12-xgrammar-0.1.14-dist
       > checking for references to /build/ in /nix/store/k5fjvcdwpl9raf5py1x7kx53pb467rpg-python3.12-xgrammar-0.1.14-dist...
       > patching script interpreter paths in /nix/store/k5fjvcdwpl9raf5py1x7kx53pb467rpg-python3.12-xgrammar-0.1.14-dist
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > Running phase: installCheckPhase
       > no Makefile or custom installCheckPhase, doing nothing
       > Running phase: pythonCatchConflictsPhase
       > Found duplicated packages in closure for dependency 'triton':
       >   triton 3.2.0 (/nix/store/p1xzr8vzj2lm9lvwc6k5lh0k5jwz3mwm-python3.12-triton-3.2.0)
       >     dependency chain:
       >       this derivation: /nix/store/0ahbaww57hy0ab4ha0p7i0k2lbiafkk1-python3.12-xgrammar-0.1.14
       >       ...depending on: /nix/store/rd8k6vbmssmn5h3m1xji5jh19mj7n9r4-python3.12-torch-2.5.1-dev
       >       ...depending on: /nix/store/p1xzr8vzj2lm9lvwc6k5lh0k5jwz3mwm-python3.12-triton-3.2.0
       >   triton 3.1.0 (/nix/store/acqimc4dlla5lspdcxwz2z3a57swvz8f-python3.12-triton-3.1.0)
       >     dependency chain:
       >       this derivation: /nix/store/0ahbaww57hy0ab4ha0p7i0k2lbiafkk1-python3.12-xgrammar-0.1.14
       >       ...depending on: /nix/store/acqimc4dlla5lspdcxwz2z3a57swvz8f-python3.12-triton-3.1.0
       >
       > Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.
       For full logs, run 'nix log /nix/store/cai9dyp4ryysq6xvgfi4x2xyqcqz8six-python3.12-xgrammar-0.1.14.drv'.
error: 1 dependencies of derivation '/nix/store/ncn95dwskkqqxdncb1pqbjwrnc3if4q4-python3.12-vllm-0.7.3.drv' failed to build
```

I'm not sure yet how it is picking up two versions of triton, but I see that the patchset includes a new definition for 3.2.0.

Also I'm not sure if the overlay for compiling for 7900XT is working properly. At least some of the packages are trying to build for multiple rocm architectures. I don't know if I wrote it incorrectly in the command or not.
