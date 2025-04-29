From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/livekit: init, nixos/lk-jwt-service: init
Date: Tue, 29 Apr 2025 04:21:26 +0000
Message-ID: <399627.rc2065412258@nixpkgs.nixlore.dev>
In-Reply-To: <399627.rc2065349253@nixpkgs.nixlore.dev>
References: <399627@nixpkgs.nixlore.dev> <399627.rc2065349253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399627#discussion_r2065412258
X-GitHub-Login: Henry-Hiles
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

> I think this should default to `"wss://127.0.0.1:${config.services.livekit.settings.port}"`
> 
> you could also only let it default to it if `config.services.livekit.enable` is true and add an assert that either config.services.livekit.enable has to be true or livekitUrl must be set

Hi I think livekit usually needs to be reverse proxied / port forwarded anyways, so I don't think there's any point to this? And wss needs a valid TLS certificate to work, so I don't think this would function anyhow?
