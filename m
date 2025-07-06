From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsStatic.postgrest (darwin)
Date: Sun, 06 Jul 2025 11:24:55 +0000
Message-ID: <422911.c3041338573@nixpkgs.nixlore.dev>
In-Reply-To: <422911@nixpkgs.nixlore.dev>
References: <422911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422911#issuecomment-3041338573
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ftr, trying this with a newer-than-9.4 GHC fails when building GHC 9.6 already:

```
configure: error: in `/private/tmp/nix-build-arm64-apple-darwin-ghc-native-bignum-9.6.7.drv-0/ghc-9.6.7-source/_build/stage1/libraries/terminfo/build':
configure: error: curses library not found, so this package cannot be built
See `config.log' for more details
```

This seems to be related to this TODO:

https://github.com/NixOS/nixpkgs/blob/a967b2febf7620b44b13c64fb9eebfae31b222c7/pkgs/development/compilers/ghc/common-hadrian.nix#L69-L80
