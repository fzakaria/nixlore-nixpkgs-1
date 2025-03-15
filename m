From: "marie-bnl" <marie-bnl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tp-auto-kbbl: enable upower service
Date: Sat, 15 Mar 2025 11:20:38 +0000
Message-ID: <388006.rc1996779589@nixpkgs.nixlore.dev>
In-Reply-To: <388006.rc1993473083@nixpkgs.nixlore.dev>
References: <388006@nixpkgs.nixlore.dev> <388006.rc1993473083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388006#discussion_r1996779589
X-GitHub-Login: marie-bnl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tp-auto-kbbl.nix b/nixos/modules/services/misc/tp-auto-kbbl.nix
> @@ -37,6 +37,8 @@ in
>    config = lib.mkIf cfg.enable {
>      environment.systemPackages = [ cfg.package ];
>  
> +    services.upower.enable = true;

I am not proficient enough in Nix to decide whether or not this should be added. On one hand I don't think tp-auto-kbbl can work without upower, but on the other hand I guess the upower service might be set up elsewhere, not in the NixOS config, so it makes sense to make it possible to disable it?
