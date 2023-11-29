From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/telegraf: Missing path for `smartctl` (from the `smartmontools` package)
Date: Wed, 29 Nov 2023 09:27:31 +0000
Message-ID: <270225.c1831525515@nixpkgs.nixlore.dev>
In-Reply-To: <270225@nixpkgs.nixlore.dev>
References: <270225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270225#issuecomment-1831525515
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> True. I ended up also having to do:
> 
> ```nix
>   systemd.services.telegraf.path = with pkgs; [
>     smartmontools "/run/wrappers"
>   ];
>   security.sudo.configFile = ''
>     telegraf ALL=(root:root) NOPASSWD: ${pkgs.smartmontools}/bin/smartctl
>   '';
> ```
> 
> to get it fully working. But your wrapper with the direct capabilities looks much nicer. Is there any chance of getting that into main nixos? I'm not familiar with the srvos project…

Sure. Just open a nixpkgs PR. I will drop it from srvos than.
