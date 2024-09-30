From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages: replace custom installPhase with buildPostgresqlExtension helper
Date: Mon, 30 Sep 2024 20:36:37 +0000
Message-ID: <344039.rc1781705915@nixpkgs.nixlore.dev>
In-Reply-To: <344039.rc1781275285@nixpkgs.nixlore.dev>
References: <344039@nixpkgs.nixlore.dev> <344039.rc1781275285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344039#discussion_r1781705915
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/buildPostgresExtension.nix b/pkgs/servers/sql/postgresql/buildPostgresExtension.nix
> @@ -0,0 +1,124 @@
> [...]
> +
> +{
> +  stdenv,
> +  postgresql,
> +}:
> +
> +args:
> +(stdenv.mkDerivation args).overrideAttrs (prevAttrs: {

Yeah, would be curious what @roberth thinks given that he introduced the pattern in the first place.
