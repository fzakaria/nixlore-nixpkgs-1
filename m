From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Image repart improvements
Date: Sat, 30 Dec 2023 01:34:40 +0000
Message-ID: <277633.rc1438454887@nixpkgs.nixlore.dev>
In-Reply-To: <277633.patch.a34af9a9556e@nixpkgs.nixlore.dev>
References: <277633@nixpkgs.nixlore.dev> <277633.patch.a34af9a9556e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277633#discussion_r1438454887
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/repart.nix b/nixos/modules/image/repart.nix
> @@ -95,6 +95,40 @@ in
> [...]
>      };
>  
> +    compression = lib.mkOption {
> +      description = "Image compression";
> +      default = { };
> +      type = lib.types.submodule ({ config, ... }: {
> +        options = {
> +          enable = lib.mkEnableOption (lib.mdDoc "Image compression");

I think it would be good to have compression enabled by default, similar to how the sd-image module does.
