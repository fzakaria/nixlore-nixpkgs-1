From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-user: enable systemd-tmpfiles-clean.timer
Date: Sat, 28 Jun 2025 13:28:15 +0000
Message-ID: <391976.rc2173247944@nixpkgs.nixlore.dev>
In-Reply-To: <391976.patch.44c7414cc634@nixpkgs.nixlore.dev>
References: <391976@nixpkgs.nixlore.dev> <391976.patch.44c7414cc634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391976#discussion_r2173247944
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

users can just imperatively drop their own tmpfiles to `~/.config/user-tmpfiles.d/*.conf`, `$XDG_RUNTIME_DIR/user-tmpfiles.d/*.conf` or `~/.local/share/user-tmpfiles.d/*.conf`, without us knowing about it during eval time.

This should probably be enabled unconditionally.
