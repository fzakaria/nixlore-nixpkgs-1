From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level/stage.nix: move most nixpkgs sets to variants
Date: Fri, 18 Jul 2025 19:54:16 +0000
Message-ID: <400351.rc2216829850@nixpkgs.nixlore.dev>
In-Reply-To: <400351.rc2216810960@nixpkgs.nixlore.dev>
References: <400351@nixpkgs.nixlore.dev> <400351.rc2216810960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400351#discussion_r2216829850
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -191,6 +191,16 @@ let
> [...]
> +    inherit
> +      lib
> +      nixpkgsFun
> +      stdenv
> +      overlays
> +      makeMuslParsedPlatform
> +      ;
> +  };

> The plan is to set it to true in CI

I think this is just a typo and you mean `false`.

I think you missed my point: When **I** use `allowVariants = false`, then it doesn't work. It doesn't do anything. The PR body mentions this:

> Also add mkOptionalOverlay, this allows us to throw an error when an attribute from an overlay isn't available unless enabled.

But apparently this has been lost during later refactors of the PR. Now all variants are unconditionally included all the time.

We currently have a prominently placed release note (including a backport) which mentions that we have a new config option `allowVariants`, but this config option is disfunctional.

I hope that clarifies it.
