From: "LoCrealloc" <LoCrealloc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/cloudflared-service: Add support for token based tunnels
Date: Wed, 07 May 2025 06:31:26 +0000
Message-ID: <404337.rc2076888252@nixpkgs.nixlore.dev>
In-Reply-To: <404337.patch.a00b3018f3e2@nixpkgs.nixlore.dev>
References: <404337@nixpkgs.nixlore.dev> <404337.patch.a00b3018f3e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404337#discussion_r2076888252
X-GitHub-Login: LoCrealloc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cloudflared.nix b/nixos/modules/services/networking/cloudflared.nix
> @@ -368,21 +421,28 @@ in
> [...]
> +            (lib.optional (tunnel.credentialsFile != null) ("credentials.json:${tunnel.credentialsFile}"))
> +          ] ++ (lib.optional (certFile != null) "cert.pem:${certFile}");
> +
> +          ExecStart =
> +            if tunnel.token != null then
> +              "${cfg.package}/bin/cloudflared tunnel run --token ${lib.escapeShellArg tunnel.token}"
> +            else if tunnel.tokenFile != null then
> +              "${cfg.package}/bin/cloudflared tunnel run --token-file ${lib.escapeShellArg tunnel.token}"

you might also want to use the loadcredential mechanism for the token file.
