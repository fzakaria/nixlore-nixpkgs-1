From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/postsrd: settings option, hardening, postfix integration
Date: Mon, 14 Jul 2025 20:34:22 +0000
Message-ID: <424954.rc2205759395@nixpkgs.nixlore.dev>
In-Reply-To: <424954.rc2205377674@nixpkgs.nixlore.dev>
References: <424954@nixpkgs.nixlore.dev> <424954.rc2205377674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424954#discussion_r2205759395
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postsrsd.nix b/nixos/modules/services/mail/postsrsd.nix
> @@ -214,97 +222,114 @@ in
> [...]
> +        ];
>        };
> -    };
>  
> -    users.groups = lib.optionalAttrs (cfg.group == "postsrsd") {
> -      postsrsd.gid = config.ids.gids.postsrsd;
> -    };
> +      systemd.services.postfix.serviceConfig.SupplementaryGroups = [ cfg.group ];

I think we need this because of `RuntimeDirectoryMode = "0750";`. Right now it has 755 for the dir and 666 for the socket which is not great.
