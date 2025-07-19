From: "sukhmel" <sukhmel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libunwind: condition doFakeLibgcc on !stdenv.hostPlatform.isStatic
Date: Sat, 19 Jul 2025 18:19:11 +0000
Message-ID: <417354.c3092496786@nixpkgs.nixlore.dev>
In-Reply-To: <417354@nixpkgs.nixlore.dev>
References: <417354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417354#issuecomment-3092496786
X-GitHub-Login: sukhmel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pkgsCross.musl64.pkgsStatic.pkgsLLVM.libunwind is not LLVM's libunwind.
> pkgsStatic.llvmPackages.libunwind

I'm not sure this is really what I have a problem with. Here's a command that fails for me in the first place, and the relevant output:
```shell
$ nix-shell -p llvmPackages.libunwind --arg crossSystem "{ config = \"x86_64-unknown-linux-musl\"; useLLVM = true; isStatic = true; }"
error: builder for '/nix/store/37c7kf9nxrp464jqnfgj3qs82x77m7cf-libunwind-static-x86_64-unknown-linux-musl-19.1.7.drv' failed with exit code 1;
error: build of '/nix/store/37c7kf9nxrp464jqnfgj3qs82x77m7cf-libunwind-static-x86_64-unknown-linux-musl-19.1.7.drv', '/nix/store/x5lg2794qwshhf2wn7x1xjs7w3lm4jqy-stdenv-darwin.drv' failed
```

Here's output for the package I found to be broken:
```shell
$ nix build "nixpkgs#pkgsCross.musl64.pkgsStatic.pkgsLLVM.libunwind"
error: builder for '/nix/store/37c7kf9nxrp464jqnfgj3qs82x77m7cf-libunwind-static-x86_64-unknown-linux-musl-19.1.7.drv' failed with exit code 1;
error: 1 dependencies of derivation '/nix/store/0lwi60brs5hh3ra6kx6mvxx6r2k3pcjq-x86_64-unknown-linux-musl-clang-wrapper-19.1.7.drv' failed to build
error: 1 dependencies of derivation '/nix/store/x5lg2794qwshhf2wn7x1xjs7w3lm4jqy-stdenv-darwin.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bww0w4qvmqc6mqsz2v46vyk78ibdv2if-libunwind-static-x86_64-unknown-linux-musl-1.8.1.drv' failed to build
```

Here's the output for `llvmPackages` substituted:
```shell
$ nix build "nixpkgs#pkgsCross.musl64.pkgsStatic.llvmPackages.libunwind"
$ readlink result                                                
/nix/store/5q7hm778z78kg0dzsgzk16p66rargvqn-libunwind-static-x86_64-unknown-linux-musl-19.1.7
$ ls -la result/lib
.r--r--r-- 136k root  1 Jan  1970 result/lib/libunwind.a
```

So to summarise: 
1. the command works with `pkgsCross.musl64.pkgsStatic.llvmPackages.libunwind`, 
2. fails on the same file with `pkgsCross.musl64.pkgsStatic.pkgsLLVM.libunwind` and `nix-shell -p llvmPackages.libunwind --arg crossSystem "{ config = \"x86_64-unknown-linux-musl\"; useLLVM = true; isStatic = true; }"`
3. but it fails directly in case of nix-shell, and in dependencies in case of a nix build, so it must be a wrong package still

Upd: just to be sure, I tried building a failing package in `pwaller/nixpkgs/fix-libunwind` and it build without issues
