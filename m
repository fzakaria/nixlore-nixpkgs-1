From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkjson: init at 0.4.0
Date: Fri, 19 Apr 2024 13:24:35 +0000
Message-ID: <305068.c2066580775@nixpkgs.nixlore.dev>
In-Reply-To: <305068@nixpkgs.nixlore.dev>
References: <305068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305068#issuecomment-2066580775
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, sorry, @athas, as I am also learning this as we go, but I just wanted to remark the same as sterni.

The minimal solution would be a file containing:

```
{ haskell, haskellPackages }: haskell.lib.justStaticExecutables (haskellPackages.callPackage .. {})
```

The only reason that the CI is not screaming at you because you are adding a file to the deprecated all-packages.nix is that it does not know what justStaticExecutables is.
