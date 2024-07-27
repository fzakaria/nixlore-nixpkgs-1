From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/speechd: avoid by default on headless systems
Date: Sat, 27 Jul 2024 17:31:31 +0000
Message-ID: <330440.rc1693993698@nixpkgs.nixlore.dev>
In-Reply-To: <330440.rc1693993356@nixpkgs.nixlore.dev>
References: <330440@nixpkgs.nixlore.dev> <330440.rc1693993356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330440#discussion_r1693993698
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/accessibility/speechd.nix b/nixos/modules/services/accessibility/speechd.nix
> @@ -17,7 +17,10 @@ in
>    options.services.speechd = {
>      # FIXME: figure out how to deprecate this EXTREMELY CAREFULLY
>      enable = mkEnableOption "speech-dispatcher speech synthesizer daemon" // {
> -      default = true;
> +      # conservative guess, as in ../misc/graphical-desktop.nix
> +      default = config.services.xserver.enable || config.services.displayManager.enable;
> +      defaultText = lib.literalExpression
> +        "config.services.xserver.enable || config.services.displayManager.enable";

We could do that.  I'm not sure which approach is better.
