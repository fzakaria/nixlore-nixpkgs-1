From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenvAdapters.useLibsFrom: use targetStdenv.cc.override
Date: Wed, 20 Mar 2024 11:17:41 +0000
Message-ID: <281371.rc1531904258@nixpkgs.nixlore.dev>
In-Reply-To: <281371.rc1531174155@nixpkgs.nixlore.dev>
References: <281371@nixpkgs.nixlore.dev> <281371.rc1531174155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281371#discussion_r1531904258
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -245,6 +246,11 @@ rec {
>           * wrapper instead? */
>          cc = targetStdenv.cc.cc;
>  
> +        /* NOTE: We must provide coreutils explicitly so that wrapCCWith
> +         * doesn't take it from pkgs, which is pkgsHostTarget, because it
> +         * would fail to run on the buildPlatform when cross-compiling. */
> +        coreutils = targetStdenv.cc.coreutils_bin;

> I'm curious if it'll break anything in Nixpkgs as I've implemented it

Within Nixpkgs it should break strictly less (e.g. the previous implementation definitely could not be compatible with various `nixpkgsFun` instances like `pkgsStatic`, because it was just discarding the old wrapper's information). The exact interaction of `useLibsFrom` and custom `wrapCCWith` invocations, and the impact out of tree are still unclear.

> I agree that there needs to be a better interface, but for the very short term work I have over the next two weeks

I agree with switching to `.override` now, but I'd like to emphasize that the issue is relevant in the short term (1mo) too because it'll be harder to delete the adapter after `24.05`
