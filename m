From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang uses old glibs without C++20 module support.
Date: Tue, 22 Oct 2024 02:52:25 +0000
Message-ID: <350358.c2428103159@nixpkgs.nixlore.dev>
In-Reply-To: <350358@nixpkgs.nixlore.dev>
References: <350358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350358#issuecomment-2428103159
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

works with pkgsLLVM
```
$ nix-shell -E '(import <nixpkgs>{}).pkgsLLVM.stdenv.mkDerivation { name = "build-env"; }'
# $CXX -std=c++23 main.cpp
# ./a.out
hello
```
`libcxxStdenv` works too.
```
$ nix-shell -E '(import <nixpkgs>{}).llvmPackages.libcxxStdenv.mkDerivation { name = "build-env"; }'
...
hello
```
