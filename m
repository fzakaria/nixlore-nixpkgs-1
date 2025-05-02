From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbird: rework server and include new component
Date: Fri, 02 May 2025 12:10:17 +0000
Message-ID: <354032.rc2071522589@nixpkgs.nixlore.dev>
In-Reply-To: <354032.rc2068078345@nixpkgs.nixlore.dev>
References: <354032@nixpkgs.nixlore.dev> <354032.rc2068078345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354032#discussion_r2071522589
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird/management.nix b/nixos/modules/services/networking/netbird/management.nix
> @@ -58,10 +58,14 @@ let
> [...]
> +      Addresses = [ cfg.relay.settings.NB_EXPOSED_ADDRESS ];
> +      CredentialsTTL = "24h";
> +      Secret._secret = cfg.relay.authSecretFile;
> +    };
>  
>      Signal = {
>        Proto = "https";
> -      URI = "${cfg.domain}:443";

This was just copied from the upstream definitions. If you enable the whole stack this will get set in `server.nix`. If you don't enable the whole stack I don't think we can set a sane default there.
