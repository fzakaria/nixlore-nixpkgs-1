From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/postsrd: settings option, hardening, postfix integration
Date: Mon, 14 Jul 2025 16:50:47 +0000
Message-ID: <424954.rc2205377674@nixpkgs.nixlore.dev>
In-Reply-To: <424954.patch.c915f104b0c8@nixpkgs.nixlore.dev>
References: <424954@nixpkgs.nixlore.dev> <424954.patch.c915f104b0c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424954#discussion_r2205377674
X-GitHub-Login: jfly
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

nit: I believe this is unnecessary. I don't have it enabled on my personal mailserver, and this works because the socket is read/write by others:

```
[jfly@doli:~]$ ls -alh /run/postsrsd/socket
srw-rw-rw- 1 postsrsd postsrsd 0 Jun 25 11:43 /run/postsrsd/socket
```

Unless some of the hardening work you did in previous commits affect this?
