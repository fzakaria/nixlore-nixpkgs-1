From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/geoclue2: add compass and static sources
Date: Wed, 14 Aug 2024 04:09:11 +0000
Message-ID: <329654.rc1716283422@nixpkgs.nixlore.dev>
In-Reply-To: <329654.patch.99c6ec49a8b7@nixpkgs.nixlore.dev>
References: <329654@nixpkgs.nixlore.dev> <329654.patch.99c6ec49a8b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329654#discussion_r1716283422
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
> @@ -265,7 +341,23 @@ in
> [...]
> +        };
>        } // mapAttrs' appConfigToINICompatible cfg.appConfig);
> +
> +    environment.etc."geolocation" = {
> +      enable = cfg.enableStaticSource;
> +      user = "geoclue";
> +      group = "geoclue";
> +      mode = "0600";

This probably won't help with "extra security" because the contents of the file will still exist, world readable, in `/nix/store`.
