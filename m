From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mullvad-vpn: use resolvconf if enabled
Date: Wed, 01 Nov 2023 20:48:37 +0000
Message-ID: <264521.rc1379317788@nixpkgs.nixlore.dev>
In-Reply-To: <264521.rc1378479787@nixpkgs.nixlore.dev>
References: <264521@nixpkgs.nixlore.dev> <264521.rc1378479787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264521#discussion_r1379317788
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mullvad-vpn.nix b/nixos/modules/services/networking/mullvad-vpn.nix
> @@ -65,6 +65,9 @@ with lib;
>          pkgs.iproute2
>          # Needed for ping
>          "/run/wrappers"
> +        # See https://github.com/NixOS/nixpkgs/issues/262681
> +        (mkIf config.networking.resolvconf.enable
> +          config.networking.resolvconf.package)

thanks, updated
