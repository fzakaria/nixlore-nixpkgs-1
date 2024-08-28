From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide/nixos: remove `with lib;` part 4
Date: Wed, 28 Aug 2024 21:48:29 +0000
Message-ID: <335631.rc1735327487@nixpkgs.nixlore.dev>
In-Reply-To: <335631.r2267279301@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev> <335631.r2267279301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631#discussion_r1735327487
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
> @@ -160,10 +157,10 @@ in
> [...]
>  
> -      checkReversePath = mkOption {
> -        type = types.either types.bool (types.enum [ "strict" "loose" ]);
> +      checkReversePath = lib.mkOption {
> +        type = lib.types.either lib.types.bool (lib.types.enum [ "strict" "loose" ]);
>          default = true;
> -        defaultText = literalMD "`true` except if the iptables based firewall is in use and the kernel lacks rpfilter support";
> +        defaultText = lib.literalMD "`true` except if the iptables based firewall is in use and the kernel lacks rplib.filter support";

revert some here
