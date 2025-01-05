From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ejabberd: support rfc42 style options
Date: Sun, 05 Jan 2025 14:38:35 +0000
Message-ID: <312316.rc1903283915@nixpkgs.nixlore.dev>
In-Reply-To: <312316.rc1903263839@nixpkgs.nixlore.dev>
References: <312316@nixpkgs.nixlore.dev> <312316.rc1903263839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312316#discussion_r1903283915
X-GitHub-Login: chuangzhu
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

Should still be possible using `include_config_file` https://docs.ejabberd.im/admin/configuration/file-format/#include-additional-files
