From: "fractalf" <fractalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: trace: warning while doing nix-env -u
Date: Sat, 08 Feb 2025 19:59:12 +0000
Message-ID: <306276.c2645921459@nixpkgs.nixlore.dev>
In-Reply-To: <306276@nixpkgs.nixlore.dev>
References: <306276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306276#issuecomment-2645921459
X-GitHub-Login: fractalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil  Why was this closed? The PR in question did not solve this problem and states:


> Outstanding issues:
> 
>     * This approach doesn't generalise well to things that aren't derivations. For example, the whole of `cudaPackages` is currently wrapped in a `lib.warn`, and `writeReferencesToFile` (a function) is as well, so these warnings persist after this PR.
> 
>     * I don't understand enough Nix internals to know why wrapping `drvPath` works here or if it's the right thing to do. In [trace: warning while doing nix-env -u #306276 (comment)](https://github.com/NixOS/nixpkgs/issues/306276#issuecomment-2302929175), @roberth suggested instead wrapping `outPath`, but for me this didn't seem to ever print the warnings.
> 
>     * The name `wrapWithWarn` should probably be changed; other candidates include `mkStub`, `mkWarnDrv`, etc.
> 
>     * `lib.derivations` is perhaps not the correct place for this helper to live, and it may need tests too – I'm unlikely to have the energy to figure this out on my own, but if someone else wants to put in the work or tell me what to do, feel free.
> 
>     * Does this negatively impact time taken to evaluate Nixpkgs? Is any impact outweighed by the UX improvement?
> 


I'm a noob nixos user, but long experience with arch/ubuntu based distros.
This issue is super annoying...

```sh
[alf@nixos:~/]$ nix-env -u
trace: warning: cudaPackages.autoAddDriverRunpath is deprecated, use pkgs.autoAddDriverRunpath instead
trace: warning: cudaPackages.autoAddOpenGLRunpathHook is deprecated, use pkgs.autoAddDriverRunpathHook instead
trace: warning: cudaPackages.autoFixElfFiles is deprecated, use pkgs.autoFixElfFiles instead
trace: warning: cudaPackages.autoAddDriverRunpath is deprecated, use pkgs.autoAddDriverRunpath instead
trace: warning: cudaPackages.autoAddOpenGLRunpathHook is deprecated, use pkgs.autoAddDriverRunpathHook instead
trace: warning: cudaPackages.autoFixElfFiles is deprecated, use pkgs.autoFixElfFiles instead
trace: warning: cudaPackages.autoAddDriverRunpath is deprecated, use pkgs.autoAddDriverRunpath instead
trace: warning: cudaPackages.autoAddOpenGLRunpathHook is deprecated, use pkgs.autoAddDriverRunpathHook instead
trace: warning: cudaPackages.autoFixElfFiles is deprecated, use pkgs.autoFixElfFiles instead
trace: warning: eww now can build for X11 and wayland simultaneously, so `eww-wayland` is deprecated, use the normal `eww` package instead.
trace: warning: lxd has been renamed to lxd-lts
trace: warning: lxd-unwrapped has been renamed to lxd-unwrapped-lts
trace: warning: nixfmt was renamed to nixfmt-classic. The nixfmt attribute may be used for the new RFC 166-style formatter in the future, which is currently available as nixfmt-rfc-style                                                                                                                                  
trace: warning: nvtop has been renamed to nvtopPackages.full
trace: warning: nvtop-amd has been renamed to nvtopPackages.amd
trace: warning: nvtop-intel has been renamed to nvtopPackages.intel
trace: warning: nvtop-msm has been renamed to nvtopPackages.msm
trace: warning: nvtop-nvidia has been renamed to nvtopPackages.nvidia
trace: warning: 'rapidjson-unstable' has been renamed to 'rapidjson'
trace: warning: writeReferencesToFile is deprecated in favour of writeClosure
```
