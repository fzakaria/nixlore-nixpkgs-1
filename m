From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/forgejo: Small cleanups and service capability changes
Date: Wed, 08 May 2024 14:37:47 +0000
Message-ID: <306457.rc1594155106@nixpkgs.nixlore.dev>
In-Reply-To: <306457.rc1593259330@nixpkgs.nixlore.dev>
References: <306457@nixpkgs.nixlore.dev> <306457.rc1593259330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306457#discussion_r1594155106
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/forgejo.nix b/nixos/modules/services/misc/forgejo.nix
> @@ -590,15 +604,16 @@ in
>          ReadWritePaths = [ cfg.customDir cfg.dump.backupDir cfg.repositoryRoot cfg.stateDir cfg.lfs.contentDir ];
>          UMask = "0027";
>          # Capabilities
> -        CapabilityBoundingSet = "";
> +        AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
> +        CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];

I talked with @networkException a few minutes ago about this, and they suggested adding something like `services.forgejo.allowPortBindBelow1024` (default `false`) instead.

This would keep the sandboxing as it for existing setups, while still allowing for `< 1024` when needed as opt-in, with better ergonomics/UX than having to manually override those 3 values in `systemd.services.forgejo.serviceConfig`.

I lean towards that as well now.

What do you think @bendlas, @adamcstephens and @pyrox0?
