From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/postsrd: settings option, hardening, postfix integration
Date: Tue, 15 Jul 2025 17:39:59 +0000
Message-ID: <424954.rc2208171659@nixpkgs.nixlore.dev>
In-Reply-To: <424954.patch.c915f104b0c8@nixpkgs.nixlore.dev>
References: <424954@nixpkgs.nixlore.dev> <424954.patch.c915f104b0c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424954#discussion_r2208171659
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postsrsd.nix b/nixos/modules/services/mail/postsrsd.nix
> @@ -93,66 +230,120 @@ in
> [...]
> +        ];
>        };
> -    };
>  
> -    users.groups = lib.optionalAttrs (cfg.group == "postsrsd") {
> -      postsrsd.gid = config.ids.gids.postsrsd;
> -    };
> +      users.users.postfix.extraGroups = [ cfg.groups ];

```suggestion
      users.users.postfix.extraGroups = [ cfg.group ];
```
