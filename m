From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.withPackages.pg_config: fix paths
Date: Fri, 27 Jun 2025 14:48:22 +0000
Message-ID: <419486.rc2172210653@nixpkgs.nixlore.dev>
In-Reply-To: <419486.patch.9a146d12448f@nixpkgs.nixlore.dev>
References: <419486@nixpkgs.nixlore.dev> <419486.patch.9a146d12448f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419486#discussion_r2172210653
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -610,66 +610,78 @@ let
> [...]
> -            postgresql
> +        pathsToLink = [
> +          "/"
> +          "/bin"
> +          "/share/postgresql/extension"
> +          # Unbreaks Omnigres' build system
> +          "/share/postgresql/timezonesets"
> +          "/share/postgresql/tsearch_data"

Why was this shipped with this mess included now?
