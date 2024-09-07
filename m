From: "xyven1" <xyven1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add serviceDefaults
Date: Sat, 07 Sep 2024 16:45:59 +0000
Message-ID: <340197.rc1748656783@nixpkgs.nixlore.dev>
In-Reply-To: <340197.rc1748035004@nixpkgs.nixlore.dev>
References: <340197@nixpkgs.nixlore.dev> <340197.rc1748035004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340197#discussion_r1748656783
X-GitHub-Login: xyven1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -98,13 +98,27 @@ let
>    package = config.security.pam.package;
>    parentConfig = config;
>  
> -  pamOpts = { config, name, ... }: let cfg = config; in let config = parentConfig; in {
> +  valueFromPath = path: value:
> +    if builtins.length path == 0
> +    then value
> +    else valueFromPath (lib.tail path) value.${lib.head path};

oh lovely
