From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] substituteAll: deprecate
Date: Wed, 02 Apr 2025 17:24:20 +0000
Message-ID: <395275.rc2025278023@nixpkgs.nixlore.dev>
In-Reply-To: <395275.rc2023742782@nixpkgs.nixlore.dev>
References: <395275@nixpkgs.nixlore.dev> <395275.rc2023742782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395275#discussion_r2025278023
X-GitHub-Login: philiptaron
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

> With the warning, substituteAll will already be forbidden in **nixpkgs** from now on, correct?

Yes, that's my understanding.

> (I'd really just like to get rid of that thing... :D)

Yeah, OK, let's go. I buy the half a year thing.
