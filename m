From: "Vladimir-csp" <Vladimir-csp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hypridle: only run the service on Hyprland
Date: Thu, 21 Nov 2024 08:24:08 +0000
Message-ID: <355416.rc1851566456@nixpkgs.nixlore.dev>
In-Reply-To: <355416.rc1851405902@nixpkgs.nixlore.dev>
References: <355416@nixpkgs.nixlore.dev> <355416.rc1851405902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355416#discussion_r1851566456
X-GitHub-Login: Vladimir-csp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/wayland/hypridle.nix b/nixos/modules/services/wayland/hypridle.nix
> @@ -10,17 +10,31 @@ let
> [...]
> -    enable = lib.mkEnableOption "hypridle, Hyprland's idle daemon";
> +    enable = lib.mkEnableOption null // {
> +      description = ''
> +        Whether to enable Hypridle, Hyprland's idle daemon.
> +
> +        ::: {.note}
> +        For this service to work properly on Hyprland, you
> +        need to have `programs.hyprland.withUWSM` enabled.

It could be compatible if you just add more targets in `WantedBy` and `After`.
