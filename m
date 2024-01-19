From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] watchdogd: init at 4.0; add module
Date: Fri, 19 Jan 2024 23:05:53 +0000
Message-ID: <264552.rc1459960864@nixpkgs.nixlore.dev>
In-Reply-To: <264552.patch.58cbe00eb63f@nixpkgs.nixlore.dev>
References: <264552@nixpkgs.nixlore.dev> <264552.patch.58cbe00eb63f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264552#discussion_r1459960864
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/watchdogd.nix b/nixos/modules/services/monitoring/watchdogd.nix
> @@ -0,0 +1,132 @@
> [...]
> +            int
> +            float
> +            str
> +          ]);
> +        in attrsOf (oneOf [
> +          valueType
> +          (attrsOf valueType)
> +        ]);

This seems wrong. If you're trying to restrict the option to only allow for a single nested layer, I think the `attrsOf` on `valueType` needs to go. Also no need for `oneOf` when there's only two options

```suggestion
        freeformType = let
          valueType = oneOf [
            bool
            int
            float
            str
          ];
        in attrsOf (either valueType (attrsOf valueType));
```
