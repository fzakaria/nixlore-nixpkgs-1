From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages: replace custom installPhase with buildPostgresqlExtension helper
Date: Mon, 30 Sep 2024 15:46:10 +0000
Message-ID: <344039.rc1781373588@nixpkgs.nixlore.dev>
In-Reply-To: <344039.rc1781278844@nixpkgs.nixlore.dev>
References: <344039@nixpkgs.nixlore.dev> <344039.rc1781278844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344039#discussion_r1781373588
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/buildPostgresExtension.nix b/pkgs/servers/sql/postgresql/buildPostgresExtension.nix
> @@ -0,0 +1,124 @@
> [...]
> +          rm -r "$out${postgresql.doc}"
> +      fi
> +
> +      if [[ -d "$out${postgresql.man}" ]]; then
> +          mkdir -p "''${man:-$out}"
> +          cp -alt "''${man:-$out}" "$out${postgresql.man}"/*
> +          rm -r "$out${postgresql.man}"
> +      fi

Yeah, right, we could probably generalize this. Let's discuss the general approach first.
