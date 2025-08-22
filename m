From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-user: enable systemd-tmpfiles-clean.timer
Date: Fri, 22 Aug 2025 10:48:31 +0000
Message-ID: <391976.rc2293395450@nixpkgs.nixlore.dev>
In-Reply-To: <391976.rc2173247944@nixpkgs.nixlore.dev>
References: <391976@nixpkgs.nixlore.dev> <391976.rc2173247944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391976#discussion_r2293395450
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/user.nix b/nixos/modules/system/boot/systemd/user.nix
> @@ -12,6 +12,9 @@ with lib;
>  let
>    cfg = config.systemd.user;
>  
> +  hasTmpfiles =
> +    cfg.tmpfiles.rules != [ ] || any (cfg': cfg'.rules != [ ]) (attrValues cfg.tmpfiles.users);

Thanks!
