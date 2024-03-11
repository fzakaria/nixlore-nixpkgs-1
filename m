From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: avoid top-level `with ...;` in lib/kernel.nix
Date: Mon, 11 Mar 2024 18:01:14 +0000
Message-ID: <295007.rc1520195930@nixpkgs.nixlore.dev>
In-Reply-To: <295007.patch.1f120c454a0d@nixpkgs.nixlore.dev>
References: <295007@nixpkgs.nixlore.dev> <295007.patch.1f120c454a0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295007#discussion_r1520195930
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/kernel.nix b/lib/kernel.nix
> @@ -1,6 +1,14 @@
>  { lib }:
>  
> -with lib;
> +let
> +  inherit (lib)
> +    mkIf
> +    optional

"lib.optional" is not used in this file, "optional" is only used as a attribute name in an attrset
