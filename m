From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/podgrab: add user/group/dataDirectory options
Date: Fri, 19 Apr 2024 09:07:16 +0000
Message-ID: <297805.rc1572070503@nixpkgs.nixlore.dev>
In-Reply-To: <297805.rc1571761495@nixpkgs.nixlore.dev>
References: <297805@nixpkgs.nixlore.dev> <297805.rc1571761495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297805#discussion_r1572070503
X-GitHub-Login: ambroisie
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

> I think podgrab would be a great candidate for using systemd's DyanamicUser setting. Since you are already using StateDirectory, systemd will manage the permissions for you instead of needing a static user & group.

I used to agree, that's why I initially wrote the module with `DynamicUser = true` :-)

> Hmm, on second thought since dataDirectory may be moved outside of StateDirectory it is probably necessary to use a static user.

Yes, precisely. As mentionned in the PR description, my goal is to use Podgrab in conjunction with Audiobookshelf, so being able to control the rights over the data directory becomes necessary.

All in all, I don't think it's a big loss to go from `DynamicUser` to a NixOS declarative `user`/`group`.
