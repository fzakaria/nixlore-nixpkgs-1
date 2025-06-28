From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sillytavern: add it
Date: Sat, 28 Jun 2025 04:46:21 +0000
Message-ID: <418452.rc2173122068@nixpkgs.nixlore.dev>
In-Reply-To: <418452.rc2169566651@nixpkgs.nixlore.dev>
References: <418452@nixpkgs.nixlore.dev> <418452.rc2169566651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418452#discussion_r2173122068
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/sillytavern.nix b/nixos/modules/services/web-apps/sillytavern.nix
> @@ -0,0 +1,134 @@
> [...]
> +  pkgs,
> +  ...
> +}:
> +
> +let
> +  cfg = config.services.sillytavern;
> +  defaultUser = "sillytavern";
> +  defaultGroup = "sillytavern";

Thank you for the suggestion! I believe `defaultUser` should not be inlined here. The reason is that I need to refer to the same default value in multiple places: both as the default for the `user` option and in the conditional that checks if the user matches the default (see `users.users.${cfg.user} = lib.mkIf (cfg.user == defaultUser) { ... }`). Inlining the value would risk these two places getting out of sync if the default ever changes. Using a shared variable ensures consistency and maintainability.

https://github.com/NixOS/nixpkgs/blob/99ecfa22fae95e1bbd1af2bc5d292785de21dd70/nixos/modules/services/web-apps/sillytavern.nix#L21
https://github.com/NixOS/nixpkgs/blob/99ecfa22fae95e1bbd1af2bc5d292785de21dd70/nixos/modules/services/web-apps/sillytavern.nix#L124
