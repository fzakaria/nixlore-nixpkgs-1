From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages: replace custom installPhase with buildPostgresqlExtension helper
Date: Mon, 30 Sep 2024 14:41:41 +0000
Message-ID: <344039.rc1781275285@nixpkgs.nixlore.dev>
In-Reply-To: <344039.r2337792124@nixpkgs.nixlore.dev>
References: <344039@nixpkgs.nixlore.dev> <344039.r2337792124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344039#discussion_r1781275285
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

Hmm, this feels a little clunky, but perhaps it's also OK.

A quick grep didn't reveal any suggestions on what to do for wrapper functions @roberth? What is the recommendation here?
