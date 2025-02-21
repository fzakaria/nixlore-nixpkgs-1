From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.beancount: 2.3.6 -> 3.1.0
Date: Fri, 21 Feb 2025 14:15:11 +0000
Message-ID: <371541.c2674665090@nixpkgs.nixlore.dev>
In-Reply-To: <371541@nixpkgs.nixlore.dev>
References: <371541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371541#issuecomment-2674665090
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One more argument for dropping support for beancount v2
> 
> New version (2.0.0) of beanprice doesn't support it either: [beancount/beanprice#98](https://github.com/beancount/beanprice/pull/98)

After some thought I really want to drop support for beancount v2 in this PR but not sure which way forward is the best.

I understand that there are people who would be inconvenienced by this but feel now is a good moment to od it. Most of the tools from the ecosystem supports beancount v3 and some supports only v3 going forward (see beanprice for example).

I see multiple ways forward

1. Have only v3
2. Have both beancount v2 and v3 in nixpkgs and use v2 by default
3. Have both beancount v2 and v3 in nixpkgs and use v3 by default

In both situation 2 and 3 it should be possible to force version using overlay similar to
```
    pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
      (pyfinal: pyprev: {
        beancount = pyprev.beancount_3; case 2
        // or
        beancount = pyprev.beancount_2; // case 3
      })
    ]
```
and have all other packages use it. However this only works as long as package itself implements support for v2 and v3 (like fava for example). If package drops support for v2 (like beanprice 2.0) it wouldn't work and one would have to have separate beanprice package for beancount v2. This could be achievable but I'm not sure if it worth it.
