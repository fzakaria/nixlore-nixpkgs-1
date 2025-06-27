From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gitea: drop mailerUseSendmail option and use PROTOCOL as an indication instead
Date: Fri, 27 Jun 2025 08:59:56 +0000
Message-ID: <384582.rc2171312950@nixpkgs.nixlore.dev>
In-Reply-To: <384582.rc2169427437@nixpkgs.nixlore.dev>
References: <384582@nixpkgs.nixlore.dev> <384582.rc2169427437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384582#discussion_r2171312950
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -906,7 +899,7 @@ in
>            "AF_UNIX"
>            "AF_INET"
>            "AF_INET6"
> -        ] ++ optional cfg.mailerUseSendmail "AF_NETLINK";
> +        ] ++ optional (useSendmail && config.services.postfix.enable) "AF_NETLINK";

Then it might not need netlink, and if it turns out to we can enable it.
