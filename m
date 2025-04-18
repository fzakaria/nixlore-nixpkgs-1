From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/livekit: init, nixos/lk-jwt-service: init
Date: Fri, 18 Apr 2025 18:27:05 +0000
Message-ID: <399627.rc2050969718@nixpkgs.nixlore.dev>
In-Reply-To: <399627.patch.6c7756d92437@nixpkgs.nixlore.dev>
References: <399627@nixpkgs.nixlore.dev> <399627.patch.6c7756d92437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399627#discussion_r2050969718
X-GitHub-Login: mweinelt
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

```suggestion
      environment = {
        LIVEKIT_URL = cfg.livekit.url;
        LIVEKIT_JWT_PORT = cfg.port;
      };
```
