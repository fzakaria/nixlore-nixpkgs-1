From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bonsaid: init
Date: Thu, 19 Dec 2024 14:29:03 +0000
Message-ID: <347818.rc1892301086@nixpkgs.nixlore.dev>
In-Reply-To: <347818.patch.26553428ce61@nixpkgs.nixlore.dev>
References: <347818@nixpkgs.nixlore.dev> <347818.patch.26553428ce61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347818#discussion_r1892301086
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/bonsaid.nix b/nixos/modules/services/desktops/bonsaid.nix
> @@ -0,0 +1,163 @@
> [...]
> +            }
> +          ];
> +        }
> +      ];
> +    };
> +    configFile = lib.mkOption {
> +      type = lib.types.path;
> +      default =

This needs a `defaultText` option, another option is to move this under `config = lib.mkIf cfg.enable {` like this: https://github.com/NixOS/nixpkgs/blob/d3c42f187194c26d9f0309a8ecc469d6c878ce33/nixos/modules/services/networking/crab-hole.nix#L144

https://github.com/user-attachments/assets/d6e99dbc-f7df-48d0-bcfd-225c828df3d1
