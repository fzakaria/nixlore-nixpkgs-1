From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pkgsCross.loongarch64-linux.stdenv` broken
Date: Mon, 10 Feb 2025 22:37:03 +0000
Message-ID: <380901.c2649413775@nixpkgs.nixlore.dev>
In-Reply-To: <380901@nixpkgs.nixlore.dev>
References: <380901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380901#issuecomment-2649413775
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed it's a `nixpkgs` deficiency. The exact attribute that fails the build is `pkgsCross.loongarch64-linux.libgcc` (a piece of `gcc` source tree built in `nixpkgs` in a very fragile way where a bunch of generated files have to manually be picked from `gcc/` directory: https://github.com/NixOS/nixpkgs/blob/0d60d4e9e051a1fe005cfade15cc547d7bcf35c7/pkgs/development/libraries/gcc/libgcc/default.nix#L101 )

Chances are adding `make loongarch-multilib.h` for `loongarch64` will be enoigh to get it back. Testing locally.
