From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/livekit: init, nixos/lk-jwt-service: init
Date: Fri, 18 Apr 2025 01:16:57 +0000
Message-ID: <399627.rc2049811526@nixpkgs.nixlore.dev>
In-Reply-To: <399627.rc2049796906@nixpkgs.nixlore.dev>
References: <399627@nixpkgs.nixlore.dev> <399627.rc2049796906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399627#discussion_r2049811526
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/lk-jwt-service.nix b/nixos/modules/services/matrix/lk-jwt-service.nix
> @@ -0,0 +1,86 @@
> [...]
> +      wants = [ "network-online.target" ];
> +      after = [ "network-online.target" ];
> +      environment.LIVEKIT_URL = cfg.livekit.url;
> +
> +      serviceConfig = {
> +        EnvironmentFile = cfg.livekit.keyFile;
> +        DynamicUser = true;
> +        User = "lk-jwt-service";

Fixed.
