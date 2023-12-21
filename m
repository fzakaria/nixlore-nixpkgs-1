From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Enter C++ mode when -lc++ is passed
Date: Thu, 21 Dec 2023 10:08:14 +0000
Message-ID: <269694.c1865987124@nixpkgs.nixlore.dev>
In-Reply-To: <269694@nixpkgs.nixlore.dev>
References: <269694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269694#issuecomment-1865987124
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To clarify, this change  is only intending to fix linking, right @Artturin ?

The matter of the #150655 bug was about finding the c++ headers when clang is invoked with a c++ file (it only works if explicitly invoked with `clang++` which is unlike any other Linux distribution).

I verified that the following would not be resolved with this PR:
```
nix-shell  \
    -E '{ pkgs ? import <nixpkgs> {} }: pkgs.clang13Stdenv.mkDerivation { name="foo";}' \
    --run 'echo "#include <vector>" > /tmp/foo.cc ; clang -c /tmp/foo.cc -o /tmp/foo.o'
```
