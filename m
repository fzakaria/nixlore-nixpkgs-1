From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: Avoid re-enabling previously disabled tests
Date: Sat, 10 Feb 2024 18:29:04 +0000
Message-ID: <287794.c1937089969@nixpkgs.nixlore.dev>
In-Reply-To: <287794@nixpkgs.nixlore.dev>
References: <287794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287794#issuecomment-1937089969
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The alternative is of course to have the following which doesn't need a new library function.
> 
> ```
> overrideCabal (drv: {
>   doCheck = !stdenv.hostPlatform.is32bit && drv.doCheck;
> }
> ```

No, that doesn't work. I tried it, but that will quickly tell you that `drv.doCheck` is not set, yet. Then I tried to do `drv.doCheck or true` or something, but that's not correct, because it would still prevent the **default** value for `mkDerivation` to kick in. I think the only way to get to the default `!isCross` behavior, without replicating it, is to not set the attribute at all.
