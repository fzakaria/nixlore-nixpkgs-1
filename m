From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.stdenv: use native Clang as a cross-compiler
Date: Wed, 20 Nov 2024 19:20:56 +0000
Message-ID: <357633.c2489370794@nixpkgs.nixlore.dev>
In-Reply-To: <357633@nixpkgs.nixlore.dev>
References: <357633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357633#issuecomment-2489370794
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```shell
$ nix-instantiate . -A pkgsCross.gnu64.llvmPackages.libcxxStdenv.cc.cc
/nix/store/a5fmlsmazqkl813s4j0bmnvfmch0an3q-clang-19.1.3.drv
$ nix-instantiate . -A pkgsCross.gnu64.pkgsLLVM.stdenv.cc.cc
/nix/store/a5fmlsmazqkl813s4j0bmnvfmch0an3q-clang-19.1.3.drv
$ nix-instantiate . -A pkgsCross.x86_64-darwin.stdenv.cc.cc
/nix/store/a5fmlsmazqkl813s4j0bmnvfmch0an3q-clang-19.1.3.drv
$ nix-instantiate . -A stdenv.cc.cc
/nix/store/a5fmlsmazqkl813s4j0bmnvfmch0an3q-clang-19.1.3.drv
$ nix-instantiate . -A clang.cc
/nix/store/a5fmlsmazqkl813s4j0bmnvfmch0an3q-clang-19.1.3.drv
$ nix-instantiate . -A llvmPackages.clang.cc
/nix/store/a5fmlsmazqkl813s4j0bmnvfmch0an3q-clang-19.1.3.drv
$ nix-instantiate . -A llvmPackages_19.clang.cc
/nix/store/a5fmlsmazqkl813s4j0bmnvfmch0an3q-clang-19.1.3.drv
```
