From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbird: rework server and include new component
Date: Fri, 02 May 2025 12:11:05 +0000
Message-ID: <354032.rc2071523405@nixpkgs.nixlore.dev>
In-Reply-To: <354032.rc2068100687@nixpkgs.nixlore.dev>
References: <354032@nixpkgs.nixlore.dev> <354032.rc2068100687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354032#discussion_r2071523405
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird/server.nix b/nixos/modules/services/networking/netbird/server.nix
> @@ -53,13 +52,13 @@ in
> [...]
>          }
>          // (optionalAttrs cfg.coturn.enable rec {
>            turnDomain = cfg.domain;
> -          turnPort = config.services.coturn.tls-listening-port;
> +          turnPort = config.services.coturn.listening-port;
>            # We cannot merge a list of attrsets so we have to redefine the whole list
>            settings = {
> +            Signal.URI = mkDefault "${cfg.domain}:${builtins.toString cfg.signal.port}";

Nothing. Should be fixed by moving into its own `optionalAttrs` block.
