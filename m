From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/livekit: init, nixos/lk-jwt-service: init
Date: Tue, 29 Apr 2025 03:28:55 +0000
Message-ID: <399627.rc2065349253@nixpkgs.nixlore.dev>
In-Reply-To: <399627.patch.6c7756d92437@nixpkgs.nixlore.dev>
References: <399627@nixpkgs.nixlore.dev> <399627.patch.6c7756d92437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399627#discussion_r2065349253
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/lk-jwt-service.nix b/nixos/modules/services/matrix/lk-jwt-service.nix
> @@ -0,0 +1,93 @@
> [...]
> +  meta.maintainers = [ lib.maintainers.quadradical ];
> +  options.services.lk-jwt-service = {
> +    enable = lib.mkEnableOption "Enable lk-jwt-service";
> +    package = lib.mkPackageOption pkgs "lk-jwt-service" { };
> +
> +    livekitUrl = lib.mkOption {
> +      type = lib.types.strMatching "^wss?://.*";
> +      example = "wss://example.com/livekit/sfu";

I think this should default to `"wss://127.0.0.1:${config.services.livekit.settings.port}"`

you could also only let it default to it if `config.services.livekit.enable` is true and add an assert that either config.services.livekit.enable has to be true or livekitUrl must be set
