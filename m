From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iwd: fix broken dhcp dns configuration
Date: Wed, 06 Dec 2023 18:54:08 +0000
Message-ID: <270355.rc1417848910@nixpkgs.nixlore.dev>
In-Reply-To: <270355.patch.d173469d3b24@nixpkgs.nixlore.dev>
References: <270355@nixpkgs.nixlore.dev> <270355.patch.d173469d3b24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270355#discussion_r1417848910
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iwd.nix b/nixos/modules/services/networking/iwd.nix
> @@ -48,33 +48,49 @@ in
> [...]
> +          && lib.hasAttrByPath [ "Network" "NameResolvingService" ] cfg.settings
> +          && cfg.settings.Network.NameResolvingService == "resolvconf";
> +      in
> +      mkIf needResolv {
> +        environment.systemPackages = [ pkgs.openresolv ];
> +
> +        systemd.services.iwd = {
> +          path = [ pkgs.openresolv ];

Maybe it should be `config.networking.resolvconf.package` as in wg-quick and other modules. Since resolvconf can also be provided by systemd and others.
