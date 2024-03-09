From: "f2k1de" <f2k1de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lldap: make user configurable
Date: Sat, 09 Mar 2024 17:52:56 +0000
Message-ID: <287873.rc1518633819@nixpkgs.nixlore.dev>
In-Reply-To: <287873.rc1488698297@nixpkgs.nixlore.dev>
References: <287873@nixpkgs.nixlore.dev> <287873.rc1488698297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287873#discussion_r1518633819
X-GitHub-Login: f2k1de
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

Sure, why make it easy and just expose the option with documentation when there is an workaround that the user has completely to figure out themselves without any hints or examples on search.nixos.org? /s
