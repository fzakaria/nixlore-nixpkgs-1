From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages.torch: use binary package for installation
Date: Fri, 02 Aug 2024 04:59:40 +0000
Message-ID: <328980.rc1701262127@nixpkgs.nixlore.dev>
In-Reply-To: <328980.rc1698377506@nixpkgs.nixlore.dev>
References: <328980@nixpkgs.nixlore.dev> <328980.rc1698377506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328980#discussion_r1701262127
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix

`liblantern` is a intermediate API between `libtorch` and `R`, maintained by the developers of `R.torch`. I think it was because calling `libtorch` from `R` was too difficult, and calling `libtorch` from `R` via `python` was too slow. 

It would be good to get everything to compile from source. I would support that effort, but I would need a Nix CUDA expert to help because I kept getting issues with CUDA version compatibility.  I was not able to successfully compile `liblantern` and `libtorch` despite spending days on the problem. 

This PR bypasses all the complexity of trying to compile `liblantern` and `libtorch` from source, as well as the complexity of ensuring the correct CUDA libraries are present on the system. Consuming `libtorch` from `python3Packages.torch` may be possible, but compiling `liblantern` against `libtorch` didn't work easily for @jbedo over at https://github.com/NixOS/nixpkgs/pull/273536#issuecomment-2246368346.

I feel the value of having this binary-only package in nixpkgs is for R users who are not nix users first. `torch` is in CRAN, and all CRAN packages are automatically included in `pkgs.rPackages`, so by the principle of least surprise, it should just work. The alternative is to cause it to fail in a way that directs the user to the [Nix R wiki](https://nixos.wiki/wiki/R) or something similar with detailed instructions for setting up their first overlay.
