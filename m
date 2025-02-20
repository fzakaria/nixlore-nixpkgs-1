From: "f0x52" <f0x52@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbird: rework server and include new component
Date: Thu, 20 Feb 2025 18:10:55 +0000
Message-ID: <354032.rc1964116518@nixpkgs.nixlore.dev>
In-Reply-To: <354032.patch.e9b138453b96@nixpkgs.nixlore.dev>
References: <354032@nixpkgs.nixlore.dev> <354032.patch.e9b138453b96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354032#discussion_r1964116518
X-GitHub-Login: f0x52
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

there's a typo in this default, the separator should be `:` (`${cfg.domain}:${...}`) instead of a `/`
