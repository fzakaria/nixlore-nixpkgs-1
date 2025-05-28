From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell.compiler.ghc902Binary: init at 9.0.2
Date: Wed, 28 May 2025 10:11:11 +0000
Message-ID: <411397.c2915757925@nixpkgs.nixlore.dev>
In-Reply-To: <411397@nixpkgs.nixlore.dev>
References: <411397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411397#issuecomment-2915757925
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took this PR, applied #410085 and built `elm-format` on aarch64-linux:

```
% file $(nix-build -A elmPackages.elm-format --argstr system aarch64-linux)/bin/elm-format
/nix/store/5cd0ml14a9wsga6nk84ymsa7fmgzfi3w-elm-format-0.8.7/bin/elm-format: ELF 64-bit LSB executable, ARM aarch64, version 1 (SYSV), dynamically linked, interpreter /nix/store/7kpxf47mzykkdn39lcnhj9z9ngpihamf-glibc-2.40-66/lib/ld-linux-aarch64.so.1, for GNU/Linux 3.10.0, stripped
```

(the first time I tried, I got a seg fault somewhere in the dependency chain, but that vanished the second time I tried - this was on the community builder, so maybe some other factors)
