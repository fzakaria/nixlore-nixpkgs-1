From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Remove --preserve-env in sudo
Date: Mon, 01 Jul 2024 20:27:36 +0000
Message-ID: <321771.rc1661507840@nixpkgs.nixlore.dev>
In-Reply-To: <321771.patch.af072cfb5514@nixpkgs.nixlore.dev>
References: <321771@nixpkgs.nixlore.dev> <321771.patch.af072cfb5514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321771#discussion_r1661507840
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -91,10 +91,10 @@ let
> [...]
>      sudo=exec
>      if [[ "$USER" != nextcloud ]]; then
> -      sudo='exec /run/wrappers/bin/sudo -u nextcloud --preserve-env=NEXTCLOUD_CONFIG_DIR --preserve-env=OC_PASS'
> +      sudo='exec /run/wrappers/bin/sudo -u nextcloud'
>      fi
> -    export NEXTCLOUD_CONFIG_DIR="${datadir}/config"
> -    $sudo \
> +    $sudo env \

This won't work if you invoke `nextcloud-occ` in a custom systemd unit since those require you to set $PATH explicitly (otherwise it'll be empty).

In other words, I think it makes sense to do `${pkgs.coreutils}/bin/env` here.
