From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] replaceVarsWith: fix checkPhase with dir set
Date: Sun, 15 Dec 2024 21:12:41 +0000
Message-ID: <365347.rc1885866044@nixpkgs.nixlore.dev>
In-Reply-To: <365347.rc1885863268@nixpkgs.nixlore.dev>
References: <365347@nixpkgs.nixlore.dev> <365347.rc1885863268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365347#discussion_r1885866044
X-GitHub-Login: wolfgangwalther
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

Correct, it was not used in the shell script.
