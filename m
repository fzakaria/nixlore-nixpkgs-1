From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bookstack: 24.12.1 -> 25.05.1, nixos/bookstack: refactor, nixosTests.bookstack: init
Date: Thu, 20 Mar 2025 13:27:14 +0000
Message-ID: <389071.rc2005646197@nixpkgs.nixlore.dev>
In-Reply-To: <389071.rc2001539590@nixpkgs.nixlore.dev>
References: <389071@nixpkgs.nixlore.dev> <389071.rc2001539590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389071#discussion_r2005646197
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/bookstack.nix b/nixos/modules/services/web-apps/bookstack.nix
> @@ -69,139 +230,129 @@ in {
> [...]
> +          };
> +          APP_URL = lib.mkOption {
> +            type = lib.types.str;
> +            default =
> +              if cfg.hostname == "localhost" then "http://${cfg.hostname}" else "https://${cfg.hostname}";
> +            defaultText = ''
> +              http(s)://''${config.services.bookstack.hostname}
> +            '';

This breaks building the manual.
