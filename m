From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-user: enable systemd-tmpfiles-clean.timer
Date: Tue, 29 Jul 2025 08:02:29 +0000
Message-ID: <391976.rc2238896830@nixpkgs.nixlore.dev>
In-Reply-To: <391976.rc2173247944@nixpkgs.nixlore.dev>
References: <391976@nixpkgs.nixlore.dev> <391976.rc2173247944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391976#discussion_r2238896830
X-GitHub-Login: schnusch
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

We could, but if the user creates rules outside his NixOS config he can also enable the unit manually.
