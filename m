From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fedimintd: init services
Date: Tue, 01 Oct 2024 14:41:00 +0000
Message-ID: <322815.rc1782992988@nixpkgs.nixlore.dev>
In-Reply-To: <322815.patch.ba727987d4a8@nixpkgs.nixlore.dev>
References: <322815@nixpkgs.nixlore.dev> <322815.patch.ba727987d4a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322815#discussion_r1782992988
X-GitHub-Login: h7x4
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

It would be great if we could make systemd's `DynamicUser` option work for this, so we don't need so many hardcoded system users with dynamic UID/GIDs. Could you try dropping the users, setting `systemd.services.<name>.serviceConfig.DynamicUser = true`, and see if it still works normally? Considering the UMask and the StateDirectory privileges, it seems likely to work
