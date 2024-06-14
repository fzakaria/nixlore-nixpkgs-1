From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wstunnel: 9.6.2 -> 9.7.0
Date: Fri, 14 Jun 2024 22:57:56 +0000
Message-ID: <319516.rc1640425027@nixpkgs.nixlore.dev>
In-Reply-To: <319516.patch.4c7c3ceb124b@nixpkgs.nixlore.dev>
References: <319516@nixpkgs.nixlore.dev> <319516.patch.4c7c3ceb124b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319516#discussion_r1640425027
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wstunnel.nix b/nixos/modules/services/networking/wstunnel.nix
> @@ -275,30 +333,20 @@ let
> [...]
> -            ${optionalString (loggingLevel != null) "--log-lvl ${loggingLevel}"} \
> -            ${attrsToArgs extraArgs} \
> -            ${utils.escapeSystemdExecArg connectTo}
> -        '';
> -        EnvironmentFile = optional (clientCfg.environmentFile != null) clientCfg.environmentFile;
> +        Environment = lib.optionals (clientCfg.loggingLevel != null) [
> +          ''RUST_LOG=${clientCfg.loggingLevel}''
> +        ];

If you use `systemd.services.<name>.environment` instead, you can get away with setting it to `null`, to unset it.
