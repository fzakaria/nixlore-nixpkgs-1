From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: compiler-rt (x86_64-linux -> aarch64-android)
Date: Wed, 22 Nov 2023 11:09:05 +0000
Message-ID: <269077.c1822564926@nixpkgs.nixlore.dev>
In-Reply-To: <269077@nixpkgs.nixlore.dev>
References: <269077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269077#issuecomment-1822564926
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`compiler-rt` is required by `buildPackages.llvmPackages.clang`, which is aliased in [`stdenv.cc`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/cross/default.nix#L74-L75) for non-prebuilt

`buildPackages.androidndkPkgs_24.clang` (default `stdenv.cc` on `aarch64-android-prebuilt`) builds though


https://github.com/axelkar/min-compiler-rt-bug-producer/blob/master/flake.lock#L9
It's the latest nixpkgs from 11 hours ago: `ac1a9af07880e360209a12b1a23b0c5d52b2fe2e`.
