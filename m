From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/geoclue2: add compass and static sources
Date: Sun, 18 Aug 2024 23:34:41 +0000
Message-ID: <329654.rc1721087823@nixpkgs.nixlore.dev>
In-Reply-To: <329654.rc1716283422@nixpkgs.nixlore.dev>
References: <329654@nixpkgs.nixlore.dev> <329654.rc1716283422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329654#discussion_r1721087823
X-GitHub-Login: stephen-huan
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

Yes, this is true, good catch. In fact it does nothing, because if the file is created from text, then it's world readable, and if it's a symlink to another file, then the permissions aren't modified. I'll keep it for now, since there's no harm.
