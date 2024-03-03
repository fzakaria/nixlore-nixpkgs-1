From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/sddm: allow running on wayland without xserver enabled
Date: Sun, 03 Mar 2024 10:00:07 +0000
Message-ID: <291913.rc1510228420@nixpkgs.nixlore.dev>
In-Reply-To: <291913.patch.476b8c276e2a@nixpkgs.nixlore.dev>
References: <291913@nixpkgs.nixlore.dev> <291913.patch.476b8c276e2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291913#discussion_r1510228420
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

This now introduces a footgun where the user can set `services.displayManager.sddm.enable` but not `services.displayManager.enable` and wonder why nothing works. Either the former should enable the latter or the assertion should be modified.
