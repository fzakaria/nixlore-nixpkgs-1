From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide/nixos: remove `with lib;` part 1
Date: Thu, 29 Aug 2024 04:05:46 +0000
Message-ID: <335603.rc1735539076@nixpkgs.nixlore.dev>
In-Reply-To: <335603.r2267617055@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev> <335603.r2267617055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603#discussion_r1735539076
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/ulogd.nix b/nixos/modules/services/logging/ulogd.nix
> @@ -1,16 +1,14 @@
> [...]
>    cfg = config.services.ulogd;
>    settingsFormat = pkgs.formats.ini { listsAsDuplicateKeys = true; };
>    settingsFile = settingsFormat.generate "ulogd.conf" cfg.settings;
>  in {
>    options = {
>      services.ulogd = {
> -      enable = mkEnableOption "ulogd, a userspace logging daemon for netfilter/iptables related logging";
> +      enable = lib.mkEnableOption "ulogd, a userspace logging daemon for netlib.filter/iptables related logging";

revert text change
