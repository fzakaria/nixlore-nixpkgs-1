From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/livekit: init, nixos/lk-jwt-service: init
Date: Fri, 18 Apr 2025 17:47:37 +0000
Message-ID: <399627.rc2050928255@nixpkgs.nixlore.dev>
In-Reply-To: <399627.patch.6c7756d92437@nixpkgs.nixlore.dev>
References: <399627@nixpkgs.nixlore.dev> <399627.patch.6c7756d92437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399627#discussion_r2050928255
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/lk-jwt-service.nix b/nixos/modules/services/matrix/lk-jwt-service.nix
> @@ -0,0 +1,84 @@
> [...]
> +    package = lib.mkPackageOption pkgs "lk-jwt-service" { };
> +
> +    livekit = {
> +      url = lib.mkOption {
> +        type = lib.types.str;
> +        description = ''
> +          The URL that livekit runs on, prefixed with `ws://` or `wss://` (recommended).
> +          For example, `wss://example.com/livekit/sfu`

This belongs into the `example` attribute of the option instead.

And I assume this is behind a reverse-proxy?
