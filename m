From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix kmscon module
Date: Wed, 11 Feb 2026 20:13:57 +0000
Message-ID: <391574.rc2795290556@nixpkgs.nixlore.dev>
In-Reply-To: <391574.rc2779928948@nixpkgs.nixlore.dev>
References: <391574@nixpkgs.nixlore.dev> <391574.rc2779928948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391574#discussion_r2795290556
X-GitHub-Login: hustlerone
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

We'd have to patch kmscon for that.

After all, some consistency regarding agetty would be nice.
