From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fedimintd: init services
Date: Wed, 02 Oct 2024 23:23:31 +0000
Message-ID: <322815.rc1785387691@nixpkgs.nixlore.dev>
In-Reply-To: <322815.rc1782992988@nixpkgs.nixlore.dev>
References: <322815@nixpkgs.nixlore.dev> <322815.rc1782992988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322815#discussion_r1785387691
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/fedimintd.nix b/nixos/modules/services/networking/fedimintd.nix
> @@ -0,0 +1,363 @@
> [...]
> +        group = cfg.group;
> +        description = "Fedimint daemon user";
> +        home = cfg.dataDir;
> +        isSystemUser = true;
> +      })
> +    ) eachFedimintd;
> +
> +    users.groups = mapAttrs' (fedimintdName: cfg: (nameValuePair "${cfg.group}" { })) eachFedimintd;

@h7x4 It works. Thanks. Giving it access to extra paths (agenix secret path) from the user config became slightly trickier (had to create a user again for the path, then to override `SupplementaryGroups`, but it works.
