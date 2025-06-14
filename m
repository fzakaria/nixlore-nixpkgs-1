From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: fix docs on default package
Date: Sat, 14 Jun 2025 21:32:30 +0000
Message-ID: <416806.rc2147341266@nixpkgs.nixlore.dev>
In-Reply-To: <416806.patch.e6cc23ba3f5b@nixpkgs.nixlore.dev>
References: <416806@nixpkgs.nixlore.dev> <416806.patch.e6cc23ba3f5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416806#discussion_r2147341266
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -120,8 +120,22 @@ in
> [...]
> +            pkgs.postgresql_16
> +          else if versionAtLeast config.system.stateVersion "23.11" then
> +            pkgs.postgresql_15
> +          else if versionAtLeast config.system.stateVersion "22.05" then
> +            pkgs.postgresql_14
> +          else
> +            pkgs.postgresql_13
> +        '';

I wonder whether just showing the default version for the respective version of the docs that is built would be a good idea?

Aka show `postgresql_16` on 24.11, etc.?

Users can still go back to the docs of other versions and see what the defaults were.

IIRC, I read somewhere that `stateVersion` is supposed to be "just an arbitrary number" and doesn't have to match NixOS releases.
