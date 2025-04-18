From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/livekit: init, nixos/lk-jwt-service: init
Date: Fri, 18 Apr 2025 00:47:37 +0000
Message-ID: <399627.rc2049798790@nixpkgs.nixlore.dev>
In-Reply-To: <399627.patch.d237673ba4c2@nixpkgs.nixlore.dev>
References: <399627@nixpkgs.nixlore.dev> <399627.patch.d237673ba4c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399627#discussion_r2049798790
X-GitHub-Login: mweinelt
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

I'm not sure if this is entirely clear. Do you have a URL to reference that explains this further? Like how are the keys generated?
