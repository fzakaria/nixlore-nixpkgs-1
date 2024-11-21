From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hypridle: only run the service on Hyprland
Date: Thu, 21 Nov 2024 08:24:46 +0000
Message-ID: <355416.rc1851567306@nixpkgs.nixlore.dev>
In-Reply-To: <355416.rc1851405902@nixpkgs.nixlore.dev>
References: <355416@nixpkgs.nixlore.dev> <355416.rc1851405902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355416#discussion_r1851567306
X-GitHub-Login: fufexan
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

Or simply add `systemd.user.services.swayidle.wantedBy = ["your-compositors-session.target"];`. This should be an admonition in the enable option's description.
