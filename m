From: "fin444" <fin444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: racket: can't find Racket executable for variant cs
Date: Wed, 29 Jan 2025 16:21:53 +0000
Message-ID: <377763.c2622107351@nixpkgs.nixlore.dev>
In-Reply-To: <377763@nixpkgs.nixlore.dev>
References: <377763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377763#issuecomment-2622107351
X-GitHub-Login: fin444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Though, it looks like overlaying with the patch doesn't resolve this issue either so more investigation may be necessary.~~

Ran with `build` instead of `switch` by mistake, this overlay does actually resolve the issue.

```nix
nixpkgs.overlays = [ (final: prev: {
	racket = prev.racket.overrideAttrs (old: {
		patches = old.patches ++ [ ./force-cs-variant.patch ];
	});
} ) ];
```
