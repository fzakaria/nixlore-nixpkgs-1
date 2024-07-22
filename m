From: "iynaix" <iynaix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fcitx: fix usage of booleans for settings
Date: Mon, 22 Jul 2024 01:16:01 +0000
Message-ID: <295514.rc1685859936@nixpkgs.nixlore.dev>
In-Reply-To: <295514.rc1685777440@nixpkgs.nixlore.dev>
References: <295514@nixpkgs.nixlore.dev> <295514.rc1685777440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295514#discussion_r1685859936
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/i18n/input-method/fcitx5.nix b/nixos/modules/i18n/input-method/fcitx5.nix
> @@ -10,6 +10,12 @@ let
>      then pkgs.qt6Packages.fcitx5-with-addons.override { inherit (cfg) addons; }
>      else pkgs.libsForQt5.fcitx5-with-addons.override { inherit (cfg) addons; };
>    settingsFormat = pkgs.formats.ini { };
> +  mkFcitxKeyValue = lib.flip lib.generators.mkKeyValueDefault "=" {

I used lib.flip as I thought it was easier to read, but it isn't necessary. I've made the changes and switched to mkKeyValue isntead.
