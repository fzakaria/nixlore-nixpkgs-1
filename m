From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fcitx: fix usage of booleans for settings
Date: Sun, 21 Jul 2024 16:54:49 +0000
Message-ID: <295514.rc1685777440@nixpkgs.nixlore.dev>
In-Reply-To: <295514.patch.a1dcafc68340@nixpkgs.nixlore.dev>
References: <295514@nixpkgs.nixlore.dev> <295514.patch.a1dcafc68340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295514#discussion_r1685777440
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/i18n/input-method/fcitx5.nix b/nixos/modules/i18n/input-method/fcitx5.nix
> @@ -10,6 +10,12 @@ let
>      then pkgs.qt6Packages.fcitx5-with-addons.override { inherit (cfg) addons; }
>      else pkgs.libsForQt5.fcitx5-with-addons.override { inherit (cfg) addons; };
>    settingsFormat = pkgs.formats.ini { };
> +  mkFcitxKeyValue = lib.flip lib.generators.mkKeyValueDefault "=" {

We don't really need this lib.flip here, right? And maybe we can use `mkKeyValue` instead of `mkFcitxKeyValue` and `inherit` it later.
