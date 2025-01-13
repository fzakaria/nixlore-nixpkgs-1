From: "axman6" <axman6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blas: fix static build
Date: Mon, 13 Jan 2025 01:01:27 +0000
Message-ID: <372600.c2586009359@nixpkgs.nixlore.dev>
In-Reply-To: <372600@nixpkgs.nixlore.dev>
References: <372600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372600#issuecomment-2586009359
X-GitHub-Login: axman6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to look into this but running into other problems - I've checked out this branch in my local `nixpkgs` clone and have tried running `nix build .#pkgsStatic.blas` but I'm getting build failures when compiling `gfortran`

```
aarch64-apple-darwin-gfortran> checking for the correct version of mpfr.h... yes
aarch64-apple-darwin-gfortran> checking for the correct version of mpc.h... yes
aarch64-apple-darwin-gfortran> checking for the correct version of the gmp/mpfr libraries... yes
aarch64-apple-darwin-gfortran> checking for the correct version of the mpc libraries... yes
aarch64-apple-darwin-gfortran> checking for isl 0.15 or later... no
aarch64-apple-darwin-gfortran> required isl version is 0.15 or later
aarch64-apple-darwin-gfortran>  `c' language required by `objc'; enabling
aarch64-apple-darwin-gfortran> configure: error:
aarch64-apple-darwin-gfortran> The following requested languages could not be built: objc,obj-c++
aarch64-apple-darwin-gfortran> Supported languages are: c,c,c++,fortran,go,jit,lto,m2,objc,obj-c++
```
I'm not really sure if this is how I should be trying to test it though - if you have a one-liner I can use that would be very helpful. It's been a long time since I've needed to test nixpkgs changes.
