From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguardhome: run --check-config before merging
Date: Sat, 02 Dec 2023 10:59:33 +0000
Message-ID: <266450.rc1412782341@nixpkgs.nixlore.dev>
In-Reply-To: <266450.patch.3e86aba9d2dc@nixpkgs.nixlore.dev>
References: <266450@nixpkgs.nixlore.dev> <266450.patch.3e86aba9d2dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266450#discussion_r1412782341
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/adguardhome.nix b/nixos/modules/services/networking/adguardhome.nix
> @@ -150,6 +150,11 @@ in
>        preStart = optionalString (cfg.settings != null) ''
>          if    [ -e "$STATE_DIRECTORY/AdGuardHome.yaml" ] \
>             && [ "${toString cfg.mutableSettings}" = "1" ]; then
> +          # First run a schema_version update on the existing configuration
> +          # This ensures that both the new config and the existing one have the same schema_version
> +          # Note: --check-config has the side effect of modifying the file at rest!
> +          ${pkgs.adguardhome}/bin/adguardhome -c "$STATE_DIRECTORY/AdGuardHome.yaml" --check-config

`${pkgs.adguardhome}/bin/adguardhome` -> `${lib.getExe adguardhome}`?
