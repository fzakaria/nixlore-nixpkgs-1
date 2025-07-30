From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-user: enable systemd-tmpfiles-clean.timer
Date: Wed, 30 Jul 2025 18:09:13 +0000
Message-ID: <391976.rc2243503579@nixpkgs.nixlore.dev>
In-Reply-To: <391976.rc2173247944@nixpkgs.nixlore.dev>
References: <391976@nixpkgs.nixlore.dev> <391976.rc2173247944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391976#discussion_r2243503579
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

Yeah, but does it hurt to just enable it unconditionally? It's one less trap to accidentially step into.

I assume other distros do the same?
