From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnupatch: 2.7.6 -> 2.7.6-unstable-2024-08-25
Date: Thu, 05 Sep 2024 05:09:07 +0000
Message-ID: <337961.rc1744809878@nixpkgs.nixlore.dev>
In-Reply-To: <337961.rc1744246117@nixpkgs.nixlore.dev>
References: <337961@nixpkgs.nixlore.dev> <337961.rc1744246117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337961#discussion_r1744809878
X-GitHub-Login: philiptaron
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

We have a check in `nixpkgs-vet` that names can't differ by case -- `food` and `FooD` are rejected. macOS and Windows are case insensitive but case-_preserving_, so we can use the filesystem for determining attrset names as `pkgs/by-name` does.
