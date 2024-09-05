From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnupatch: 2.7.6 -> 2.7.6-unstable-2024-08-25
Date: Thu, 05 Sep 2024 04:51:26 +0000
Message-ID: <337961.rc1744798387@nixpkgs.nixlore.dev>
In-Reply-To: <337961.rc1744246117@nixpkgs.nixlore.dev>
References: <337961@nixpkgs.nixlore.dev> <337961.rc1744246117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337961#discussion_r1744798387
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -184,6 +184,25 @@ with pkgs;
> [...]
> +        autoconf
> +        automake
> +      ];
> +      substitutions = {
> +        inherit gnulib;
> +      };
> +    } ../build-support/setup-hooks/gnulib-bootstrap.sh
> +  ) { };

Hm, I’d at least expect pkgs/by-name to be case-insensitive (or rather forcing all package names to be lower-case and erroring otherwise) since that’s a reasonable behavior given that macOS and Windows use case-insensitive filesystems by default. I’m not sure if that’s the case though.
