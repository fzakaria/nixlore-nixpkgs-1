From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Gancio service fixes
Date: Tue, 10 Sep 2024 10:58:31 +0000
Message-ID: <340782.rc1751734339@nixpkgs.nixlore.dev>
In-Reply-To: <340782.patch.3a33b6c3a846@nixpkgs.nixlore.dev>
References: <340782@nixpkgs.nixlore.dev> <340782.patch.3a33b6c3a846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340782#discussion_r1751734339
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/gancio.nix b/nixos/modules/services/web-apps/gancio.nix
> @@ -260,21 +267,21 @@ in
> [...]
>                recommendedProxySettings = true;
>              };
>            };
>          }
>        ];
>      };
> +    # for nginx to access gancio socket
> +    users.users.nginx.extraGroups = [ config.users.users.${cfg.user}.group ];

```suggestion
    users.users."${config.services.nginx.user}".extraGroups = [ config.users.users.${cfg.user}.group ];
```

The nginx user is configurable.
