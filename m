From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unwritten style guides should be written
Date: Tue, 22 Sep 2026 14:13:55 +0000
Message-ID: <387072.c5778102687@nixpkgs.nixlore.dev>
In-Reply-To: <387072@nixpkgs.nixlore.dev>
References: <387072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387072#issuecomment-5778102687
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I associate `overrideAttrs` with these two issues:
- Unclear interfaces
- More variants to build, test and think about

The latter is just a reason to think of alternatives first, not a fatal problem, so I'll focus on the first.

IMO any *external* reliance on `.override`/`.overrideAttrs` is an anti-pattern, because it's messing with the internals, and it will be entirely unknown (or unclear) to a package maintainer what changes they can or should not make to the definition of their package. We can't expect maintainers to take `overrideAttrs` users into account, because it's too much surface area.

`overrideAttrs` calls are elephant paths we can turn into recognized interfaces.
I'd like to see more uses of `passthru` and `finalAttrs.finalPackage.overrideAttrs` to make those external needs explicit in the package itself. Here's an example:

https://github.com/NixOS/nixpkgs/blob/d4bff64ad63ff84484ef2204c1328924725c1c82/pkgs/by-name/ra/radicle-explorer/package.nix#L54-L56

It makes it clear that there's more going on in this package, and everyone can take that into account when doing work on the package.
When a better solution comes along (baked in config is not that great generally), we can even nudge users of that attribute to a better solution by means of an evaluation warning, without causing any breakage until after the deprecation window.
