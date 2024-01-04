From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/jellyfin: add directory options
Date: Thu, 04 Jan 2024 19:50:51 +0000
Message-ID: <277220.rc1442186095@nixpkgs.nixlore.dev>
In-Reply-To: <277220.rc1439909857@nixpkgs.nixlore.dev>
References: <277220@nixpkgs.nixlore.dev> <277220.rc1439909857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277220#discussion_r1442186095
X-GitHub-Login: fsnkty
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

also applied this to the group setup for consistency if nothing else, hope that's fine
