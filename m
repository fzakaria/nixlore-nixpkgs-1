From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] overseerr: init at 1.34.0
Date: Tue, 27 May 2025 20:35:34 +0000
Message-ID: <399266.rc2110177277@nixpkgs.nixlore.dev>
In-Reply-To: <399266.patch.50b7400d9343@nixpkgs.nixlore.dev>
References: <399266@nixpkgs.nixlore.dev> <399266.patch.50b7400d9343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399266#discussion_r2110177277
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/overseerr.nix b/nixos/modules/services/misc/overseerr.nix
> @@ -0,0 +1,106 @@
> [...]
> +        group = cfg.group;
> +        home = cfg.dataDir;
> +        uid = config.ids.uids.overseerr;
> +      };
> +    };
> +
> +    users.groups = lib.mkIf (cfg.group == "overseerr") {
> +      overseerr.gid = config.ids.gids.overseerr;

```suggestion
      overseerr = { };
```
