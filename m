From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix kmscon module
Date: Thu, 12 Feb 2026 18:39:58 +0000
Message-ID: <391574.rc2800484546@nixpkgs.nixlore.dev>
In-Reply-To: <391574.rc2779928948@nixpkgs.nixlore.dev>
References: <391574@nixpkgs.nixlore.dev> <391574.rc2779928948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391574#discussion_r2800484546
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

Yes indeed, that's what I meant, I didn't notice that the new PR is by a different author.

I'll have a look at it tomorrow.

@hustlerone are you OK with this? Attribution was maintained in the new PR for your commit that was cherry-picked from here.
