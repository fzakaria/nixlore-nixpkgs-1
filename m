From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/podgrab: add user/group/dataDirectory options
Date: Fri, 19 Apr 2024 04:16:49 +0000
Message-ID: <297805.rc1571761495@nixpkgs.nixlore.dev>
In-Reply-To: <297805.patch.65251f102d3f@nixpkgs.nixlore.dev>
References: <297805@nixpkgs.nixlore.dev> <297805.patch.65251f102d3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297805#discussion_r1571761495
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

I think podgrab would be a great candidate for using systemd's `DyanamicUser` setting. Since you are already using StateDirectory, systemd will manage the permissions for you instead of needing a static user & group.
