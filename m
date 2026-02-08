From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix kmscon module
Date: Sun, 08 Feb 2026 22:05:34 +0000
Message-ID: <391574.rc2779928948@nixpkgs.nixlore.dev>
In-Reply-To: <391574.patch.0b68ffcf72d7@nixpkgs.nixlore.dev>
References: <391574@nixpkgs.nixlore.dev> <391574.patch.0b68ffcf72d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391574#discussion_r2779928948
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/ttys/kmscon.nix b/nixos/modules/services/ttys/kmscon.nix
> @@ -80,35 +86,60 @@ in
> [...]
>    config = mkIf cfg.enable {
> -    systemd.packages = [ cfg.package ];
> +    meta.maintainers = with lib.maintainers; [ hustlerone ];
> +    systemd.packages = [
> +      cfg.package
> +    ];
>  
>      systemd.services."kmsconvt@" = {

Why are you repeating here a bunch of settings that will already be loaded by the service included in the package? I think you should only set the options that are not already in the upstream service.
