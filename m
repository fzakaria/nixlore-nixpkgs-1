From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/podgrab: add user/group/dataDirectory options
Date: Fri, 19 Apr 2024 04:43:15 +0000
Message-ID: <297805.rc1571781651@nixpkgs.nixlore.dev>
In-Reply-To: <297805.rc1571761495@nixpkgs.nixlore.dev>
References: <297805@nixpkgs.nixlore.dev> <297805.rc1571761495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297805#discussion_r1571781651
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/podgrab.nix b/nixos/modules/services/misc/podgrab.nix
> @@ -22,28 +24,59 @@ in
> [...]
> +        CONFIG = "${stateDir}/config";
> +        DATA = cfg.dataDirectory;
>          GIN_MODE = "release";
>          PORT = toString cfg.port;
>        };
>        serviceConfig = {
> -        DynamicUser = true;
> +        User = cfg.user;

Hmm, on second thought since `dataDirectory` may be moved outside of StateDirectory it is probably necessary to use a static user.

Unfortunately, I haven't found an easy way to move or bind mount StateDirectory to a different location.
