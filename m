From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/47] treewide/nixos: remove `with lib;` part 11
Date: Tue, 31 Dec 2024 20:30:51 +0000
Message-ID: <369234.rc1900259240@nixpkgs.nixlore.dev>
In-Reply-To: <369234.rc1899202771@nixpkgs.nixlore.dev>
References: <369234@nixpkgs.nixlore.dev> <369234.rc1899202771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369234#discussion_r1900259240
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
> @@ -60,7 +57,7 @@ let
>        exit $_status
>      '';
>  
> -  path = with pkgs; map getBin
> +  path = with pkgs; map lib.getBin

Yeah, I think your script has an error when there's an inner `with`.
