From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/strongswan: improve testing of both swanctl and base strongswan module
Date: Sun, 05 Jan 2025 17:51:13 +0000
Message-ID: <370840.rc1903314232@nixpkgs.nixlore.dev>
In-Reply-To: <370840.rc1903312395@nixpkgs.nixlore.dev>
References: <370840@nixpkgs.nixlore.dev> <370840.rc1903312395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370840#discussion_r1903314232
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/strongswan.nix b/nixos/modules/services/networking/strongswan.nix
> @@ -81,6 +82,8 @@ in
>    options.services.strongswan = {
>      enable = mkEnableOption "strongSwan";
>  
> +    package = mkPackageOption pkgs "strongswan" { };

> It's not being used. The unit is referencing pkgs directly, and there is a with cfg there.

Then these `pkgs.strongswan` should be replaced with `cfg.package`.
