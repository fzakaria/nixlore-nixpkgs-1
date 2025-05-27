From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] overseerr: init at 1.34.0
Date: Tue, 27 May 2025 21:53:57 +0000
Message-ID: <399266.rc2110360231@nixpkgs.nixlore.dev>
In-Reply-To: <399266.rc2110168769@nixpkgs.nixlore.dev>
References: <399266@nixpkgs.nixlore.dev> <399266.rc2110168769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399266#discussion_r2110360231
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/overseerr.nix b/nixos/modules/services/misc/overseerr.nix
> @@ -0,0 +1,106 @@
> [...]
> +      allowedTCPPorts = [ cfg.port ];
> +    };
> +
> +    users.users = lib.mkIf (cfg.user == "overseerr") {
> +      overseerr = {
> +        group = cfg.group;
> +        home = cfg.dataDir;
> +        uid = config.ids.uids.overseerr;

You don't need to use `DynamicUser` but the _ids_ must not be statically allocated. Your code originally shouldn't have worked anyway because there were no values set for `config.ids.uids.overseerr` or `config.ids.gids.overseerr`, which in the olden days would be set in `nixos/modules/misc/ids.nix`.

I'm not familiar with the implications of `DynamicUser` so I won't comment on that.
