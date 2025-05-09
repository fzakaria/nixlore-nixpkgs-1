From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: improve local peer authentication with default map
Date: Fri, 09 May 2025 10:36:02 +0000
Message-ID: <404315.rc2081410415@nixpkgs.nixlore.dev>
In-Reply-To: <404315.rc2077803356@nixpkgs.nixlore.dev>
References: <404315@nixpkgs.nixlore.dev> <404315.rc2077803356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404315#discussion_r2081410415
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

So this proposal to name the rule "all" was just meant to create a 1:1 mapping between map names and database names. The hydra module currently targets the `hydra` database, so its name would be `hydra`. This would just prevent a name conflict in case somebody wants to add a database `nixos`, where the name for their map would already be taken.

**But:** With the argument in the other comment, I think this should be targeting specific *users*, so the name should be `postgres` instead.
