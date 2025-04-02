From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] substituteAll: deprecate
Date: Wed, 02 Apr 2025 06:46:48 +0000
Message-ID: <395275.rc2024171170@nixpkgs.nixlore.dev>
In-Reply-To: <395275.rc2023742782@nixpkgs.nixlore.dev>
References: <395275@nixpkgs.nixlore.dev> <395275.rc2023742782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395275#discussion_r2024171170
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/substitute/substitute-all.nix b/pkgs/build-support/substitute/substitute-all.nix
> @@ -6,21 +6,24 @@ let
> [...]
> -  throw ''
> -    Argument names for `pkgs.substituteAll` must:
> -      - start with a lower case ASCII letter
> -      - only contain ASCII letters, digits and underscores
> -    Found invalid argument names: ${lib.concatStringsSep ", " invalidArgs}.
> -  ''
> +# TODO(@wolfgangwalther): Remove substituteAll, the nix function, after 25.05 branch-off.
> +lib.warn "substituteAll is deprecated and will be removed in 25.11. Use replaceVars instead." (

Just to confirm: With the warning, `substituteAll` will already be forbidden **in nixpkgs** from now on, correct? In that case, we could also wait another release, sure.

Although I don't really see why. There's not really a difference for stable users, they'd still have half a year to get rid of those warnings. I can see a difference for unstable users, so we could push it out a few weeks, but we'd already have 6 weeks from now till branch-off, so do we really need to?

(I'd really just like to get rid of that thing... :D)
