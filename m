From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lldap: make user configurable
Date: Tue, 13 Feb 2024 23:04:16 +0000
Message-ID: <287873.rc1488698297@nixpkgs.nixlore.dev>
In-Reply-To: <287873.patch.d6506891cc83@nixpkgs.nixlore.dev>
References: <287873@nixpkgs.nixlore.dev> <287873.patch.d6506891cc83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287873#discussion_r1488698297
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/lldap.nix b/nixos/modules/services/databases/lldap.nix
> @@ -111,9 +143,9 @@ in
> [...]
>          StateDirectory = "lldap";
>          WorkingDirectory = "%S/lldap";
> -        User = "lldap";
> -        Group = "lldap";
> -        DynamicUser = true;
> +        User = cfg.user;
> +        Group = cfg.group;
> +        DynamicUser = cfg.dynamicUser;

I feel like just adding these options doesn't buy us much. A module user will still have to understand the concept of systemd dynamic users, in order to know that they need to set it to `false` in order to interact with the service user. And at that point, they might just as easily reach into `systemd.services.lldap.serviceConfig` with `mkForce`.
