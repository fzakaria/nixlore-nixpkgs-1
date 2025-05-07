From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: improve local peer authentication with default map
Date: Wed, 07 May 2025 14:43:09 +0000
Message-ID: <404315.rc2077803356@nixpkgs.nixlore.dev>
In-Reply-To: <404315.patch.3d29b7d3a208@nixpkgs.nixlore.dev>
References: <404315@nixpkgs.nixlore.dev> <404315.patch.3d29b7d3a208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404315#discussion_r2077803356
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -676,12 +683,19 @@ in
>        (mkBefore "# Generated file; do not edit!")
>        (mkAfter ''
>          # default value of services.postgresql.authentication
> -        local all all              peer
> +        local all all              peer map=nixos

An alternative name for the default map would be `all`. This would make it easy to have others specify custom maps for their specific databases. The hydra module does this, for example: Their database is named `hydra` and their map `hydra-users` (it could be just `hydra`, too...).
