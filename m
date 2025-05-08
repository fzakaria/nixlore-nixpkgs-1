From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [24.11]: ci/eval/compare: support optional byName argument
Date: Thu, 08 May 2025 08:26:53 +0000
Message-ID: <405159.rc2079168548@nixpkgs.nixlore.dev>
In-Reply-To: <405159.rc2079149256@nixpkgs.nixlore.dev>
References: <405159@nixpkgs.nixlore.dev> <405159.rc2079149256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405159#discussion_r2079168548
X-GitHub-Login: numinit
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

Yeah, I think @RossComputerGuy added that comment initially so I kept it. But, yeah, the end result is pretty much just formatting after all the changes.
