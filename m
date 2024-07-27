From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/speechd: avoid by default on headless systems
Date: Sat, 27 Jul 2024 18:39:20 +0000
Message-ID: <330440.rc1694002098@nixpkgs.nixlore.dev>
In-Reply-To: <330440.rc1693993356@nixpkgs.nixlore.dev>
References: <330440@nixpkgs.nixlore.dev> <330440.rc1693993356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330440#discussion_r1694002098
X-GitHub-Login: SuperSandro2000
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

I've added the generic graphic module and it's purpose is to collect all those things, that you only want to turn on on graphical systems, like this setting.
