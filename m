From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.postgresql-libpq-configure: unbreak
Date: Sun, 27 Oct 2024 09:54:04 +0000
Message-ID: <350404.c2439932708@nixpkgs.nixlore.dev>
In-Reply-To: <350404@nixpkgs.nixlore.dev>
References: <350404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350404#issuecomment-2439932708
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this enough to build `postgresql-libpq_0_11_0_0` with the `use-pkg-config` flag, which we currently do with `postgresql-libpq` in `configuration-nix.nix`?

I think it's not, yet. I went down that rabbit hole yesterday - the flag would need to be set for cabal2nix, to generate the right dependencies in `hackage-packages.nix`. Which lead me to the fact that flags are hardcoded in the cabal2nix repo, which lead to... aahhh. Why?

It would be really cool if cabal2nix wouldn't just use one flag hardcoded, but would output an expression with conditionals instead.. something like:

```nix
  "postgresql-libpq_0_11_0_0" = callPackage
    ({ mkDerivation, ...
     , usePkgConfig ? false
     }:
     mkDerivation {
       ...
       libraryHaskellDepends = [
         base bytestring unix
       ] ++ lib.optionals usePkgConfig [ postgresql-libpq-pkgconfig ]
       ++ lib.optionals (!usePkgConfig [ postgresql-libpq-configure ];
       ...
     }) {};
```

With that system we could also support cross-compiling better because `if os(windows)` etc. could be transformed into conditional expressions based on `stdenv.hostPlatform`...

Ok, anyway, back to reality - how can we fix it here, so that `postgresql-libpq` will continue to use the pkg-config approach for better cross-compilation?
