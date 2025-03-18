From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbird: rework server and include new component
Date: Tue, 18 Mar 2025 11:35:10 +0000
Message-ID: <354032.rc2000844567@nixpkgs.nixlore.dev>
In-Reply-To: <354032.rc1964116518@nixpkgs.nixlore.dev>
References: <354032@nixpkgs.nixlore.dev> <354032.rc1964116518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354032#discussion_r2000844567
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird/server.nix b/nixos/modules/services/networking/netbird/server.nix
> @@ -53,31 +52,35 @@ in
> [...]
>        signal = {
> -        domain = mkDefault cfg.domain;
>          enable = mkDefault cfg.enable;
> -        enableNginx = mkDefault cfg.enableNginx;
> +      };
> +
> +      relay = {
> +        settings.NB_EXPOSED_ADDRESS = mkDefault "rel://${cfg.domain}/${builtins.toString cfg.relay.port}";

Should be fixed
