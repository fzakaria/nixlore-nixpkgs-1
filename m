From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pkgsStatic.haskellPackages: run checks by default
Date: Sat, 21 Dec 2024 19:13:33 +0000
Message-ID: <342094.c2558210104@nixpkgs.nixlore.dev>
In-Reply-To: <342094@nixpkgs.nixlore.dev>
References: <342094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342094#issuecomment-2558210104
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pkgsStatic.cachix

This fails to build on master right now as well, because `git` doesn't build in pkgsStatic.

> pkgsStatic.haskellPackages.cabal2nix

On my way t building that I got the same build failure for 3 packages in a row - and I assume there are going to be **many** more:

```
       > Building test suite 'spec' for http-types-0.12.4..
       > ghc: could not execute: hspec-discover
```

This is because of code similar to this:

https://github.com/Vlix/http-types/blob/master/test/Spec.hs#L1C2-L1C44

I'm not sure, yet, whether that's because hspec-discover is prefixed somehow or whether it's not passed as nativeBuildInput or ... I don't know.

In any case, this needs a generic solution.
