From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Image repart improvements
Date: Sat, 30 Dec 2023 02:07:28 +0000
Message-ID: <277633.rc1438457954@nixpkgs.nixlore.dev>
In-Reply-To: <277633.rc1438454887@nixpkgs.nixlore.dev>
References: <277633@nixpkgs.nixlore.dev> <277633.rc1438454887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277633#discussion_r1438457954
X-GitHub-Login: nikstur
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

I'm against this because whenever you need the files for testing, you need them uncompressed. Uncompressing them first in every test leads to a lot of boilerplate and ultimately to more large images ending up in the cache.

Privately, I've compressed the images by default too but have reverted back to uncompressed now because of this reason.
