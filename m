From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenvAdapters.extendMkDerivationArgs: move from let-in
Date: Thu, 31 Oct 2024 21:12:43 +0000
Message-ID: <350350.rc1825169358@nixpkgs.nixlore.dev>
In-Reply-To: <350350.rc1809574656@nixpkgs.nixlore.dev>
References: <350350@nixpkgs.nixlore.dev> <350350.rc1809574656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350350#discussion_r1825169358
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -171,12 +168,22 @@ rec {
> [...]
> +  /* Modify a stdenv so as to extend `mkDerivation`'s arguments.
> +     A stronger version of `addAttrsToDerivation`.
> +
> +     Example:
> +      requestCcache = extendMkDerivationArgs
> +        (oldAttrs: { requiredSysteFeatures = oldAttrs.requiredSysteFeatures or [ ] ++ [ "ccache" ]; });
> +  */
> +  extendMkDerivationArgs =

Hmmm, I think you're right. Internally since `extension` is passed to `overrideAttrs`, it's a more descriptive name which hopefully indicates `extension` can be of the form `final: prev: blarg`.
