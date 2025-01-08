From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ejabberd: support rfc42 style options
Date: Wed, 08 Jan 2025 13:02:43 +0000
Message-ID: <312316.rc1907150375@nixpkgs.nixlore.dev>
In-Reply-To: <312316.rc1903263839@nixpkgs.nixlore.dev>
References: <312316@nixpkgs.nixlore.dev> <312316.rc1903263839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312316#discussion_r1907150375
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ejabberd.nix b/nixos/modules/services/networking/ejabberd.nix
> @@ -54,8 +58,20 @@ in {
>  
>        configFile = lib.mkOption {
>          type = lib.types.nullOr lib.types.path;
> -        description = "Configuration file for ejabberd in YAML format";
> -        default = null;
> +        description = ''

Sad I had to throw away my enums & other type restraints, but I was able to set these macros. I needed to create a ejabberd-data-setup.service that could create ${runtimeDir}/.env so the main ejabberd.service could load this EnvironmentFile. I think there could be some ergonomics here for a script that can run to create the .env file.
