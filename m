From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/livekit: init, nixos/lk-jwt-service: init
Date: Fri, 18 Apr 2025 20:18:06 +0000
Message-ID: <399627.rc2051077111@nixpkgs.nixlore.dev>
In-Reply-To: <399627.rc2050969718@nixpkgs.nixlore.dev>
References: <399627@nixpkgs.nixlore.dev> <399627.rc2050969718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399627#discussion_r2051077111
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/lk-jwt-service.nix b/nixos/modules/services/matrix/lk-jwt-service.nix
> @@ -0,0 +1,84 @@
> [...]
> +  config = lib.mkIf cfg.enable {
> +    systemd.services.lk-jwt-service = {
> +      description = "Minimal service to issue LiveKit JWTs for MatrixRTC";
> +      documentation = [ "https://github.com/element-hq/lk-jwt-service" ];
> +      wantedBy = [ "multi-user.target" ];
> +      wants = [ "network-online.target" ];
> +      after = [ "network-online.target" ];
> +      environment.LIVEKIT_URL = cfg.livekit.url;

Fixed.
