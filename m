From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin `stdenvNoCC` pulls in full compiler
Date: Sat, 26 Apr 2025 15:39:05 +0000
Message-ID: <371465.c2832324196@nixpkgs.nixlore.dev>
In-Reply-To: <371465@nixpkgs.nixlore.dev>
References: <371465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371465#issuecomment-2832324196
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry to bother again.

It looks like this issue is not fully fixed. I see with current unstable (507b63021ada5fee621b6ca371c4fca9ca46f52c), the dependency on `clang-unwrapped` is still there:
```
> nix why-depends nixpkgs#stdenvNoCC nixpkgs#llvmPackages.clang-unwrapped
/nix/store/ziy3jxmzjncsbi431j32686d9pi3c6xw-stdenv-darwin
└───/nix/store/kgbfazf2npzbwf1yw1n3cbc8gdhh17hx-apple-sdk-11.3
    └───/nix/store/x3bdc5hhm06j0s2dhp63rw2rs86bl65l-cctools-binutils-darwin-1010.6
        └───/nix/store/9ywg16p7a14wrwjbflaq81sjm9i44pp7-clang-19.1.7
```

Consequently, the `stdenvNoCC` closure remains large:
```
> nix path-info --closure-size --human-readable nixpkgs#stdenvNoCC
/nix/store/ziy3jxmzjncsbi431j32686d9pi3c6xw-stdenv-darwin	   1.1 GiB
```

It looks like #392695 removed `extraBuildInputs`, but the SDK is still pulled in via (at least) `defaultBuildInputs`:
```
> nix eval nixpkgs#stdenvNoCC.extraBuildInputs
[ ]
> nix eval nixpkgs#stdenvNoCC.defaultBuildInputs
[ «derivation /nix/store/c9s7bqqlrjhwjbrrh02hj59ird4ww8fi-apple-sdk-11.3.drv» ]
```

Should `defaultBuildInputs` also be emptied [here](https://github.com/NixOS/nixpkgs/blob/507b63021ada5fee621b6ca371c4fca9ca46f52c/pkgs/top-level/stage.nix#L64)?
