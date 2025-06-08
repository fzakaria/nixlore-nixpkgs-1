From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcWithPackages: check for existence of dylib dir before find
Date: Sun, 08 Jun 2025 12:35:53 +0000
Message-ID: <414242.c2954039099@nixpkgs.nixlore.dev>
In-Reply-To: <414242@nixpkgs.nixlore.dev>
References: <414242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414242#issuecomment-2954039099
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On non-boot packages, the `dynamic-library-dirs:` section looks like this:
```
dynamic-library-dirs:
    /nix/store/6nsv9a9f64dm2qk57sw2d7llf7svz8km-StateVar-1.2.2/lib/ghc-9.8.4/lib/aarch64-osx-ghc-9.8.4
    /nix/store/3578d0cacv8qb9mfp8na803svifqllrg-ncurses-6.5/lib
    /nix/store/9yhjz5n1j4m810q9hqjl3czs2rhvglq1-libffi-39/lib
    /nix/store/v3l2cvzc07qvgfb8647ib3yp7rwcdyk3-gmp-with-cxx-6.3.0/lib
    /nix/store/fhza62gkyw0mp1h2zls6pl1832zjjf26-libiconv-109/lib
    /nix/store/xppzbf3fssn7g35ixgzifkwj54x419n5-libcxx-19.1.7/lib
    /nix/store/zqc178w2vh4lkxmy3znl5s2xl7d401nr-compiler-rt-libc-19.1.7/lib
    /nix/store/xdp9yf1r58jzfw1rh68qdhp0d923l07w-libresolv-83/lib
    /nix/store/w2gmrz3ki4lqwb0gw95bjsrwlhknq8ks-libsbuf-14.1.0/lib
    /nix/store/jmq7mr51dql3w8y26kzf4j1s62k6mfww-libutil-72/lib
```

For boot packages, the `dynamic-library-dirs:` section looks like this:
```
dynamic-library-dirs: ${pkgroot}/../lib/aarch64-osx-ghc-9.8.4
```

It seems to me that we need to parse the `dynamic-library-dirs` more carefully, ensure that we can handle multiline versions of the field, and also expand variables like `${pkgroot}`. Is there a native tool provided by Cabal/GHC which we can use to do this? Trying to get this right in shell seems extremely fraught.
