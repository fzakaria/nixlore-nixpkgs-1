From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/livekit: init, nixos/lk-jwt-service: init
Date: Fri, 18 Apr 2025 01:12:59 +0000
Message-ID: <399627.rc2049809844@nixpkgs.nixlore.dev>
In-Reply-To: <399627.rc2049798790@nixpkgs.nixlore.dev>
References: <399627@nixpkgs.nixlore.dev> <399627.rc2049798790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399627#discussion_r2049809844
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/livekit.nix b/nixos/modules/services/networking/livekit.nix
> @@ -0,0 +1,128 @@
> [...]
> +  meta.maintainers = with lib.maintainers; [ quadradical ];
> +  options.services.livekit = {
> +    enable = lib.mkEnableOption "Enable the livekit server";
> +    package = lib.mkPackageOption pkgs "livekit" { };
> +
> +    keyFile = lib.mkOption {
> +      type = lib.types.path;
> +      description = "LiveKit key file, with syntax `LIVEKIT_KEYS=\"key: secret\"`;";

I'll expand upon this, but I'm not able to find good documentation. This is the only area where I can see it documented: https://docs.livekit.io/home/self-hosting/local/
