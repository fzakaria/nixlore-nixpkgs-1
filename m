From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/forgejo: Small cleanups and service capability changes
Date: Wed, 08 May 2024 01:11:17 +0000
Message-ID: <306457.rc1593259330@nixpkgs.nixlore.dev>
In-Reply-To: <306457.patch.3069a99eaa02@nixpkgs.nixlore.dev>
References: <306457@nixpkgs.nixlore.dev> <306457.patch.3069a99eaa02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306457#discussion_r1593259330
X-GitHub-Login: bendlas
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

Should we maybe only  get this, when `port < 1024`?

Often deployments will be behind nginx and on unprivileged ports.
