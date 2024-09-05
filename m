From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services.mpd: remove `with lib;`
Date: Thu, 05 Sep 2024 17:47:30 +0000
Message-ID: <339100.rc1745941860@nixpkgs.nixlore.dev>
In-Reply-To: <339100.patch.674e5ad68a64@nixpkgs.nixlore.dev>
References: <339100@nixpkgs.nixlore.dev> <339100.patch.674e5ad68a64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339100#discussion_r1745941860
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
> @@ -207,31 +204,31 @@ in {
> [...]
> +    systemd.sockets.mpd = lib.mkIf cfg.startWhenNeeded {
>        wantedBy = [ "sockets.target" ];
>        listenStreams = [
>          ""  # Note: this is needed to override the upstream unit
>          (if pkgs.lib.hasPrefix "/" cfg.network.listenAddress
>            then cfg.network.listenAddress
> -          else "${optionalString (cfg.network.listenAddress != "any") "${cfg.network.listenAddress}:"}${toString cfg.network.port}")
> +          else "${lib.optionalString (cfg.network.listenAddress != "lib.any") "${cfg.network.listenAddress}:"}${toString cfg.network.port}")

revert
