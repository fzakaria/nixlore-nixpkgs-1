From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kamailio: 5.7.2 -> 5.7.3, refactor expression
Date: Sun, 26 Nov 2023 12:38:14 +0000
Message-ID: <269455.rc1405391694@nixpkgs.nixlore.dev>
In-Reply-To: <269455.rc1405377004@nixpkgs.nixlore.dev>
References: <269455@nixpkgs.nixlore.dev> <269455.rc1405377004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269455#discussion_r1405391694
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sip/kamailio/default.nix b/pkgs/servers/sip/kamailio/default.nix
> @@ -1,76 +1,117 @@
> [...]
>      which
> +    bison
> +    flex
>    ];
>  
> -  configurePhase = ''
> +  configurePhase = let
> +    modules = [

Setting it as an input parameter has one big disadvantage: if you want to just add one module you automatically clear the default list and you have to repeat (at least most of) it, which makes it much less user friendly.

I changed to an attribute of the derivation. Now it can be easily customized with `overrideAttrs`.
