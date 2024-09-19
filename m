From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Pyinstaller
Date: Thu, 19 Sep 2024 20:51:10 +0000
Message-ID: <342931.c2362149384@nixpkgs.nixlore.dev>
In-Reply-To: <342931@nixpkgs.nixlore.dev>
References: <342931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342931#issuecomment-2362149384
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Based on https://github.com/pyinstaller/pyinstaller?tab=readme-ov-file#requirements-and-tested-platforms, it seems like `ldd` and the `binutils` stuff is only required on linux. Maybe we could just throw in a `lib.optionals stdenv.isLinux` here?
> 
> https://github.com/NixOS/nixpkgs/blob/99dc8785f6a0adac95f5e2ab05cc2e1bf666d172/pkgs/development/python-modules/pyinstaller/default.nix#L40-L42
> 
> Do you know if more needed to be done to fix the darwin build? Feel free to open a PR if you'd like.

You need `macolib` which I am looking to make a package for and I think `clang` I still have to test if you need `clang`.
I am looking to make a pr in a couple of days to fix both pyinstaller and package `macholib`
