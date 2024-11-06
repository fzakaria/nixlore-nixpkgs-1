From: "aforemny" <aforemny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.mingwW64.pkgsStatic.stdenv
Date: Wed, 06 Nov 2024 09:17:44 +0000
Message-ID: <281596.c2459089807@nixpkgs.nixlore.dev>
In-Reply-To: <281596@nixpkgs.nixlore.dev>
References: <281596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281596#issuecomment-2459089807
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, is there any possible work around for this? (just facing this now after upgrading from 22.11 to 24.05)

The work-around is to ["properly" instantiate cross compilation](https://github.com/NixOS/nixpkgs/pull/303849#issuecomment-2132263374).

Compare the following on nixos-24.05 at dc2e0028d274394f73653c7c90cc63edbb696be1.
```console
❯ nix-build '<nixpkgs>' -A pkgsCross.mingwW64.pkgsStatic.stdenv
[..]
checking host system type... Invalid configuration 'x86_64-w64-windows-gnu': Kernel 'windows' not known to work with OS 'gnu'.
configure: error: /nix/store/516kai7nl5dxr792c0nzq0jp8m4zvxpi-bash-5.2p32/bin/bash ./build-aux/config.sub x86_64-w64-windows-gnu failed
error: builder for '/nix/store/j8yx9qfk3yyfq2p5w7k0lmg2xkbypfkr-mingw_w64-headers-static-11.0.1.drv' failed with exit code 1;
```
vs
```console
❯ nix-build --expr '(import <nixpkgs> { crossSystem = { config = "x86_64-w64-mingw32"; isStatic = true; }; }).stdenv'
/nix/store/m77b2dla2w3k8cx4ggjdmm2j8nldy6j6-stdenv-linux
```
The problem is not that static mingw64 cross-compilation is broken. The problem is that `pkgsCross` and `pkgsStatic` cannot be arbitrarily combined.
