From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/screen: fix assertion to actually execute, by moving it outside of mkIf.
Date: Fri, 17 May 2024 22:03:39 +0000
Message-ID: <312210.rc1605580568@nixpkgs.nixlore.dev>
In-Reply-To: <312210.rc1604546632@nixpkgs.nixlore.dev>
References: <312210@nixpkgs.nixlore.dev> <312210.rc1604546632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312210#discussion_r1605580568
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/screen.nix b/nixos/modules/programs/screen.nix
> @@ -13,6 +13,7 @@ in
>  
>        screenrc = lib.mkOption {
>          type = with lib.types; nullOr lines;
> +        default = null;

Done. And removed the `nullOr` from the type too, since setting it null would have no benefit.
