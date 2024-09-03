From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncplay: add missing options
Date: Tue, 03 Sep 2024 01:23:33 +0000
Message-ID: <338579.rc1741327909@nixpkgs.nixlore.dev>
In-Reply-To: <338579.patch.8119ec6478de@nixpkgs.nixlore.dev>
References: <338579@nixpkgs.nixlore.dev> <338579.patch.8119ec6478de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338579#discussion_r1741327909
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncplay.nix b/nixos/modules/services/networking/syncplay.nix
> @@ -70,30 +238,30 @@ in
> [...]
>        group = mkOption {
>          type = types.str;
> -        default = "nogroup";
> +        default = "syncplay";
>          description = ''
>            Group to use when running Syncplay.
>          '';
>        };

Note that with `DynamicUser`, these only set the name of the user and group, and it would default to `syncplay` anyway (derived from the systemd unit name). Therefore, these options won’t work the same way they did as before, and they’re not very useful either. Two options here:

1. Use `lib.mkRemovedOptionModule` to deprecate the options.
2. Default these to `null`, and disable `DynamicUser` if they’re set, if there’s a good reason people might want to run `syncplay` as a specific persistent user (long‐term state?).
