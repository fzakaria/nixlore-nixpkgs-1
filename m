From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] check-meta: wrap maintainers attribute to include team members
Date: Tue, 06 May 2025 07:13:45 +0000
Message-ID: <402991.rc2074859242@nixpkgs.nixlore.dev>
In-Reply-To: <402991.rc2074846068@nixpkgs.nixlore.dev>
References: <402991@nixpkgs.nixlore.dev> <402991.rc2074846068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402991#discussion_r2074859242
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -589,11 +593,24 @@ let
> [...]
>      }
> +    // {
> +      # Maintainers should be inclusive of teams.
> +      # Note that there may be external consumers of this API (repology, for instance) -
> +      # if you add a new maintainer or team attribute please ensure that this expectation is still met.
> +      maintainers =
> +        attrs.meta.maintainers or [ ]
> +        ++ concatMap (team: team.members or [ ]) attrs.meta.teams or [ ];

I mean, we could always just punt it back onto the consumer -- we already had this potential duplication pre-`meta.teams`, so it wouldn't be a change, just a nicety.
