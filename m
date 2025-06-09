From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] simutrans: 121.0 -> 124.3.1; adopt, refactor
Date: Mon, 09 Jun 2025 18:57:33 +0000
Message-ID: <308395.rc2136287635@nixpkgs.nixlore.dev>
In-Reply-To: <308395.rc2132762287@nixpkgs.nixlore.dev>
References: <308395@nixpkgs.nixlore.dev> <308395.rc2132762287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308395#discussion_r2136287635
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simutrans/package.nix b/pkgs/by-name/si/simutrans/package.nix
> @@ -2,196 +2,439 @@
> [...]
> +          inspect ? false,
> +        }:
> +        mkPak {
> +          inherit pakName prefix inspect;
> +          src = fetcher { inherit url hash; };
> +        }
> +      )
> +      {

i think for now, though, it's fine? we might want to expand the `pakSpec` into its own packageset (cc @makuru-org you suggested this to me?), and at *that* point it makes a lot of sense to split them all into separate files. but with how it currently works, i don't think there's much of a need to separate them. not yet. maybe in a followup PR that splits them as suggested.
