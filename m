From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rundeck: init
Date: Thu, 04 Jun 2026 10:04:40 +0000
Message-ID: <375846.rc3355143074@nixpkgs.nixlore.dev>
In-Reply-To: <375846.patch.ea9083e1572b@nixpkgs.nixlore.dev>
References: <375846@nixpkgs.nixlore.dev> <375846.patch.ea9083e1572b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375846#discussion_r3355143074
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rundeck.nix b/nixos/modules/services/web-apps/rundeck.nix
> @@ -0,0 +1,653 @@
> [...]
> +
> +let
> +  cfg = config.services.rundeck;
> +  formatConfig = lib.mapAttrsToList (name: value: "${name}=${toString value}");
> +  effectivePort = if cfg.ssl.enable then cfg.ssl.port else cfg.serverPort;
> +  scheme = if cfg.ssl.enable then "https" else "http";
> +  defaultServerURL = "${scheme}://${cfg.serverHostname}:${toString effectivePort}";
> +  effectiveServerURL = if cfg.serverURL != "" then cfg.serverURL else defaultServerURL;

why add these in a let block when we could just expose them via `cfg.serverURL.default`?
