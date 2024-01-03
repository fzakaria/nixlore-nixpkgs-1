From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/jellyfin: add directory options
Date: Wed, 03 Jan 2024 02:43:43 +0000
Message-ID: <277220.rc1440017878@nixpkgs.nixlore.dev>
In-Reply-To: <277220.rc1439909857@nixpkgs.nixlore.dev>
References: <277220@nixpkgs.nixlore.dev> <277220.rc1439909857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277220#discussion_r1440017878
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellyfin.nix b/nixos/modules/services/misc/jellyfin.nix
> @@ -37,67 +74,73 @@ in
> [...]
> -        ];
> -        SystemCallErrorNumber = "EPERM";
> +    systemd = {
> +      tmpfiles.settings.jellyfinDirs = {
> +        "${cfg.dataDir}"."d" = {
> +          mode = "0700";
> +          user = cfg.user;
> +          group = cfg.group;

`inherit (cfg) user group;` can be applied to all of the tmpfiles rules
