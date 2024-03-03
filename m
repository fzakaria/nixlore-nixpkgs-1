From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/sddm: allow running on wayland without xserver enabled
Date: Sun, 03 Mar 2024 13:08:26 +0000
Message-ID: <291913.rc1510262838@nixpkgs.nixlore.dev>
In-Reply-To: <291913.rc1510228420@nixpkgs.nixlore.dev>
References: <291913@nixpkgs.nixlore.dev> <291913.rc1510228420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291913#discussion_r1510262838
X-GitHub-Login: SuperSandro2000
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

You're right. Either my fork is already getting out of sync or I did a bad rebase but on my fork this was set to true.

But in general there is still another PR required to be able to truly turn of xserver when using plasma 6 without enabling extra bits and keeping thins running.
