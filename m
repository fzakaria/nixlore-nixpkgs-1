From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix custom hardening settings when using `__structuredAttrs = true;`
Date: Sat, 02 Nov 2024 15:40:11 +0000
Message-ID: <353142.c2453026428@nixpkgs.nixlore.dev>
In-Reply-To: <353142@nixpkgs.nixlore.dev>
References: <353142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353142#issuecomment-2453026428
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should still look into those two, though:
> 
> ```
> pkgs/build-support/go/module.nix:      if [[ $NIX_HARDENING_ENABLE =~ "pie" ]]; then
> pkgs/build-support/go/package.nix:      if [[ $NIX_HARDENING_ENABLE =~ "pie" ]]; then
> ```
> 
> It could very well be that some go modules/packages are built with structuredAttrs on, in which case this is relevant, I think.

And there is one more thing wrong with this check, too: if "pie" is part of a longer hardening flag, e.g. "applepie", this will do the wrong thing.

So I think we should do the following for this:

```
if [[ " ${NIX_HARDENING_ENABLE[*]} " =~ " pie " ]]; then
```

This works with strings and arrays and avoids the applepie problem.
