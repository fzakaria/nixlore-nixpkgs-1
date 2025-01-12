From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/syncthing: define and handle encryptionPassword option
Date: Sun, 12 Jan 2025 19:59:25 +0000
Message-ID: <342138.rc1912526145@nixpkgs.nixlore.dev>
In-Reply-To: <342138.patch.0bc8c16f7da3@nixpkgs.nixlore.dev>
References: <342138@nixpkgs.nixlore.dev> <342138.patch.0bc8c16f7da3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342138#discussion_r1912526145
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -378,11 +445,30 @@ in {
> [...]
>  
>                    devices = mkOption {
> -                    type = types.listOf types.str;
> +                    type = types.oneOf [
> +                      (types.listOf types.str)
> +                      (types.attrsOf (types.submodule ({ name, ... }: {
> +                        freeformType = settingsFormat.type;
> +                        options = {

nit: We should add `deviceId` here as well. I'm pretty sure it counts as a "valuable option" (to use the [terminology from RFC42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md#valuable-options))
