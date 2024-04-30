From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] scenefx: init at 0.1; swayfx-unwrapped: 0.3.2 -> 0.4, decouple from sway-unwrapped and other cleanup
Date: Tue, 30 Apr 2024 10:36:20 +0000
Message-ID: <307813.rc1584551820@nixpkgs.nixlore.dev>
In-Reply-To: <307813.rc1584273858@nixpkgs.nixlore.dev>
References: <307813@nixpkgs.nixlore.dev> <307813.rc1584273858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307813#discussion_r1584551820
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/sway/package.nix b/pkgs/by-name/sw/sway/package.nix
> @@ -13,9 +13,12 @@
>  
>  assert extraSessionCommands != "" -> withBaseWrapper;
>  
> -with lib;
> -
>  let
> +  inherit (builtins) replaceStrings;

Does it matter?

https://github.com/NixOS/nixpkgs/blob/7cc549772d12d0e3aceafa2eef2fd6b44fd1eafe/lib/strings.nix#L15-L31
