From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] replaceVarsWith: fix checkPhase with dir set
Date: Sun, 15 Dec 2024 21:51:16 +0000
Message-ID: <365347.rc1885895242@nixpkgs.nixlore.dev>
In-Reply-To: <365347.rc1885863268@nixpkgs.nixlore.dev>
References: <365347@nixpkgs.nixlore.dev> <365347.rc1885863268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365347#discussion_r1885895242
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-2.nix b/nixos/modules/system/boot/stage-2.nix
> @@ -11,26 +11,28 @@ let
>  
>    useHostResolvConf = config.networking.resolvconf.enable && config.networking.useHostResolvConf;
>  
> -  bootStage2 = pkgs.substituteAll {
> +  bootStage2 = pkgs.replaceVarsWith {
>      src = ./stage-2-init.sh;
> -    shellDebug = "${pkgs.bashInteractive}/bin/bash";

Introduced here: https://github.com/NixOS/nixpkgs/commit/ee163c2c8012cdc5cdd8efce06a380e38e3018d7

Made ineffective here: https://github.com/NixOS/nixpkgs/commit/ac53b25f167746cff0885ee28c6a172a43b81984

Things like this are my rationale for desiring the checkPhase that blows up if the thing substituted isn't there. It's so easy to keep things entangled for literal decades when they're dead as a doornail.
