From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: Avoid re-enabling previously disabled tests
Date: Sat, 10 Feb 2024 18:09:32 +0000
Message-ID: <287794.c1937085851@nixpkgs.nixlore.dev>
In-Reply-To: <287794@nixpkgs.nixlore.dev>
References: <287794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287794#issuecomment-1937085851
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The alternative is of course to have the following which doesn't need a new library function.

```
overrideCabal (drv: {
  doCheck = !stdenv.hostPlatform.is32bit && drv.doCheck;
}
```

> This is currently broken, because the hadrian-based GHC 9.6.x doesn't provide ghc-iserv, so it can't build template haskell.

FTR, I don't think that's the issue. It would surprise me if GHC uses iserv somehow without `-fexternal-interpreter` being passed.
