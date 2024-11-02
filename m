From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix custom hardening settings when using `__structuredAttrs = true;`
Date: Sat, 02 Nov 2024 15:31:26 +0000
Message-ID: <353142.c2453024220@nixpkgs.nixlore.dev>
In-Reply-To: <353142@nixpkgs.nixlore.dev>
References: <353142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353142#issuecomment-2453024220
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > pkgs/build-support/bintools-wrapper/add-hardening.sh:for flag in ${NIX_HARDENING_ENABLE_@suffixSalt@-}; do
> 
> This is the line we're currently fixing.

No, I omitted the line we are fixing already. This is exactly the same lin in a different file.

> > pkgs/build-support/bintools-wrapper/add-flags.sh:    NIX_HARDENING_ENABLE
> 
> Hmm, this will indeed break (I think). Will look into it.

I started to look into that, but I really don't get what `mangleVarList` does and can't tell whether it's affected or not.

> Regarding the rest: what's the suggested course of action here? These will need to be touched when structuredAttrs=true is the new default or shall we do that earlier (haven't thought about the how though).

I'd say we don't need to touch anything that isn't structuredAttrs=true right now. We can do that later. Many of those seem to be specific to that derivation, so not critical until that derivation becomes structured.

We should still look into those two, though:

```
pkgs/build-support/go/module.nix:      if [[ $NIX_HARDENING_ENABLE =~ "pie" ]]; then
pkgs/build-support/go/package.nix:      if [[ $NIX_HARDENING_ENABLE =~ "pie" ]]; then
```

It could very well be that some go modules/packages are built with structuredAttrs on, in which case this is relevant, I think.
