From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/livekit: init, nixos/lk-jwt-service: init
Date: Fri, 18 Apr 2025 00:45:33 +0000
Message-ID: <399627.rc2049797891@nixpkgs.nixlore.dev>
In-Reply-To: <399627.patch.6c7756d92437@nixpkgs.nixlore.dev>
References: <399627@nixpkgs.nixlore.dev> <399627.patch.6c7756d92437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399627#discussion_r2049797891
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/lk-jwt-service.nix b/nixos/modules/services/matrix/lk-jwt-service.nix
> @@ -0,0 +1,86 @@
> [...]
> +    enable = lib.mkEnableOption "Enable lk-jwt-service";
> +    package = lib.mkPackageOption pkgs "lk-jwt-service" { };
> +
> +    livekit = {
> +      url = lib.mkOption {
> +        type = lib.types.str;
> +        description = "The URL that livekit runs on, prefixed with `ws://` or `wss://` (recommended).";
> +      };

Provide an example for this option. Ideally similar to what would be used in production. For the domain part use `example.com`.
