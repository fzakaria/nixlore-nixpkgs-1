From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/sddm: allow running on wayland without xserver enabled
Date: Sun, 03 Mar 2024 12:40:30 +0000
Message-ID: <291913.rc1510256724@nixpkgs.nixlore.dev>
In-Reply-To: <291913.rc1510228420@nixpkgs.nixlore.dev>
References: <291913@nixpkgs.nixlore.dev> <291913.rc1510228420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291913#discussion_r1510256724
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/sddm.nix b/nixos/modules/services/display-managers/sddm.nix
> @@ -234,9 +247,9 @@ in
> [...]
>        {
> -        assertion = xcfg.enable;
> +        assertion = xcfg.enable || cfg.wayland.enable;
>          message = ''
> -          SDDM requires services.xserver.enable to be true
> +          SDDM requires either services.xserver.enable or services.displayManager.sddm.wayland.enable to be true
>          '';
>        }

You defined this option in `nixos/modules/services/display-managers/default.nix`. Without setting that to true as well the generated display-manager systemd service has a broken unit file and can't even start. I marked this line because one option is adjusting the assertion.
