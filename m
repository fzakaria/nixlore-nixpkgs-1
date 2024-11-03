From: "felixscheinost" <felixscheinost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runInLinuxVM: add `hostPkgs`
Date: Sun, 03 Nov 2024 11:56:46 +0000
Message-ID: <352946.c2453400074@nixpkgs.nixlore.dev>
In-Reply-To: <352946@nixpkgs.nixlore.dev>
References: <352946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352946#issuecomment-2453400074
X-GitHub-Login: felixscheinost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Artturin 

thanks again for the PR fixing (among other I presume) `pkgsCross.aarch64-multiplatform.qemu_kvm`.

I experimented a little bit with your branch but I am not sure if using `pkgsCross` is really the right fit for my usecase of running `runInLinuxVM` on Darwin.

I made similar changes to this PR on top of your branch, just replacing `hostPkgs` with `buildPackages`. My current problem is that `linux` and some stuff required for `initrd` fail evaluation when using `pkgsCross` as well:

```
error: Package ‘kmod-31’ in /Users/fesc/Development/nixpkgs/pkgs/os-specific/linux/kmod/default.nix:76 is not available on the requested hostPlatform
```

```
error: Package ‘pahole-1.27’ in /Users/fesc/Development/nixpkgs/pkgs/by-name/pa/pahole/package.nix:55 is not available on the requested hostPlatform:
```

I am sure those can be fixed but the underlying problem is that still all used derivations are different, right? So when using `runInLinuxVM` on Darwin the chance is very high that either 1) some packages don't support being cross-compiled or 2) you are required to recompile lots of packages as cache.nixos.org doesn't have them.

This doesn't just affect what's used for `runInLinuxVM` itself but also the derivation passed in, right? Because currently `runInLInuxVM` doesn't change the `system` of the derivation like I did in this PR. That means, that on Darwin `runInLinuxVM` will only work, if the input drv is also from `pkgsCross`.

My concern is that this also increases the chance of the result being different on Linux vs Darwin.

I think in reality it is a very pragramtic and useful solution to have two instances of `pkgs` like I propose in this PR, as it completely eliminates any possible bugs introduced by cross-compilation. I really just want the "regular" (native) QEMU, coreutils, bash on the host and the "regular" Linux, systemd, ... inside the VM.

Does that make sense?
