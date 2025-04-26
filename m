From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.discourse: fix eval
Date: Sat, 26 Apr 2025 11:34:44 +0000
Message-ID: <401991.rc2061266257@nixpkgs.nixlore.dev>
In-Reply-To: <401991.patch.4e38abeb8af8@nixpkgs.nixlore.dev>
References: <401991@nixpkgs.nixlore.dev> <401991.patch.4e38abeb8af8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401991#discussion_r2061266257
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/discourse.nix b/nixos/tests/discourse.nix
> @@ -3,209 +3,207 @@
> [...]
> -            };
> +      environment.systemPackages = [ pkgs.jq ];
> +
> +      services.postgresql.package = pkgs.postgresql_15;
> +
> +      services.discourse = {
> +        enable = true;
> +        package = pkgs.discourse;

This shouldn't be required, doesn't it?
