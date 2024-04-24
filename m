From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/forgejo: Small cleanups and service capability changes
Date: Wed, 24 Apr 2024 15:27:51 +0000
Message-ID: <306457.rc1578088119@nixpkgs.nixlore.dev>
In-Reply-To: <306457.patch.3069a99eaa02@nixpkgs.nixlore.dev>
References: <306457@nixpkgs.nixlore.dev> <306457.patch.3069a99eaa02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306457#discussion_r1578088119
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/forgejo.nix b/nixos/modules/services/misc/forgejo.nix
> @@ -621,14 +627,10 @@ in
> [...]
> -        # is resolved.
> -        GITEA_WORK_DIR = cfg.stateDir;
> -        GITEA_CUSTOM = cfg.customDir;
>        };
>      };
>  
> -    services.openssh.settings.AcceptEnv = mkIf (!cfg.settings.START_SSH_SERVER or false) "GIT_PROTOCOL";
> +    services.openssh.settings.AcceptEnv = mkIf (!cfg.settings.server.START_SSH_SERVER or false) "GIT_PROTOCOL";

I think I would prefer it, if you could more this into another commit.
So two commits in total.

One for the `GITEA_`/`FORGEJO_` prefix thingy, and one for fixing #306205.
