From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [24.11]: ci/eval/compare: support optional byName argument
Date: Thu, 08 May 2025 08:14:31 +0000
Message-ID: <405159.rc2079149256@nixpkgs.nixlore.dev>
In-Reply-To: <405159.patch.fe49b3cf3b69@nixpkgs.nixlore.dev>
References: <405159@nixpkgs.nixlore.dev> <405159.patch.fe49b3cf3b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405159#discussion_r2079149256
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/maintainers.nix b/ci/eval/compare/maintainers.nix
> @@ -41,7 +45,16 @@ let
> [...]
> +      meta = pkg.package.meta or { };
> +    in
> +    pkg
> +    // {
> +      # TODO: Refactor this so we can ping entire teams instead of the individual members.
> +      # Note that this will require keeping track of GH team IDs in "maintainers/teams.nix".
> +      maintainers = meta.maintainers or [ ];
> +    }

The left-over of this change is quite pointless on master...
