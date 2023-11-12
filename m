From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flatpak: pass system icons and fonts
Date: Sun, 12 Nov 2023 11:47:27 +0000
Message-ID: <262462.rc1390391913@nixpkgs.nixlore.dev>
In-Reply-To: <262462.r1726225278@nixpkgs.nixlore.dev>
References: <262462@nixpkgs.nixlore.dev> <262462.r1726225278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262462#discussion_r1390391913
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/fonts/fontdir.nix b/nixos/modules/config/fonts/fontdir.nix
> @@ -29,7 +29,8 @@ in
>  
>        enable = mkOption {
>          type = types.bool;
> -        default = false;
> +        default = config.services.flatpak.enable;

Maybe enable it explicitly in the flatpak module. That way people will not be able to just override it accidentally. It will also be properly shown in nixos-option as defined by flatpak.
