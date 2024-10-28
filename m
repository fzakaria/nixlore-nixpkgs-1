From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sway-unwrapped: 1.9 -> 1.10
Date: Mon, 28 Oct 2024 10:54:16 +0000
Message-ID: <351752.rc1818841929@nixpkgs.nixlore.dev>
In-Reply-To: <351752.patch.eb382ecd5226@nixpkgs.nixlore.dev>
References: <351752@nixpkgs.nixlore.dev> <351752.patch.eb382ecd5226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351752#discussion_r1818841929
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/sway.nix b/nixos/modules/programs/wayland/sway.nix
> @@ -85,9 +85,10 @@ in
> [...]
>      extraPackages = lib.mkOption {
>        type = with lib.types; listOf package;
> -      default = with pkgs; [ swaylock swayidle foot dmenu wmenu ];
> +      # Packages used in default config
> +      default = with pkgs; [ brightnessctl foot grim pactl wmenu ];
>        defaultText = lib.literalExpression ''
> -        with pkgs; [ swaylock swayidle foot dmenu wmenu ];
> +        with pkgs; [ brightnessctl foot grim pactl wmenu ];

```suggestion
        with pkgs; [ brightnessctl foot grim pulseaudio wmenu ];
```
