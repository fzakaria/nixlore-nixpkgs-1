From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/56] treewide/nixos: remove `with lib;` part 6
Date: Sun, 29 Dec 2024 20:57:06 +0000
Message-ID: <337780.rc1899192175@nixpkgs.nixlore.dev>
In-Reply-To: <337780.patch.dceba1039afb@nixpkgs.nixlore.dev>
References: <337780@nixpkgs.nixlore.dev> <337780.patch.dceba1039afb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337780#discussion_r1899192175
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/v2raya.nix b/nixos/modules/services/networking/v2raya.nix
> @@ -4,35 +4,32 @@
> [...]
>      services.v2raya = {
> -      enable = options.mkEnableOption "the v2rayA service";
> +      enable = lib.mkEnableOption "the v2rayA service";
>  
> -      package = options.mkPackageOption pkgs "v2raya" { };
> -      cliPackage = options.mkPackageOption pkgs "v2ray" {
> +      package = lib.mkPackageOption pkgs "v2raya" { };
> +      cliPackage = lib.mkPackageOption pkgs "v2ray" {

this was done by hand, because my script can not resolve this.
