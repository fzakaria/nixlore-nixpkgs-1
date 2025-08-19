From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] fctix5 packages and module update
Date: Tue, 19 Aug 2025 21:37:00 +0000
Message-ID: <417815.rc2286390928@nixpkgs.nixlore.dev>
In-Reply-To: <417815.patch.43d364787c56@nixpkgs.nixlore.dev>
References: <417815@nixpkgs.nixlore.dev> <417815.patch.43d364787c56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417815#discussion_r2286390928
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/i18n/input-method/fcitx5.nix b/nixos/modules/i18n/input-method/fcitx5.nix
> @@ -149,7 +139,10 @@ in
>  
>      environment.variables = {
>        XMODIFIERS = "@im=fcitx";
> -      QT_PLUGIN_PATH = [ "${fcitx5Package}/${pkgs.qt6.qtbase.qtPluginPrefix}" ];
> +      QT_PLUGIN_PATH = [
> +        "${fcitx5Package}/${pkgs.qt5.qtbase.qtPluginPrefix}"
> +        "${fcitx5Package}/${pkgs.qt6.qtbase.qtPluginPrefix}"
> +      ];

This change is unnecessary, qt5 picks up plugins from `/run/current-system`, where fctix5 already resides.
