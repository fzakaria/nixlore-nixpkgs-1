From: "three" <three@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] karakeep: module tweaks and added module test
Date: Tue, 03 Jun 2025 23:14:59 +0000
Message-ID: <412414.rc2125097338@nixpkgs.nixlore.dev>
In-Reply-To: <412414.patch.36108e91af04@nixpkgs.nixlore.dev>
References: <412414@nixpkgs.nixlore.dev> <412414.patch.36108e91af04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412414#discussion_r2125097338
X-GitHub-Login: three
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/karakeep.nix b/nixos/modules/services/web-apps/karakeep.nix
> @@ -81,143 +68,164 @@ in
> [...]
> -      serviceConfig = {
> -        User = "karakeep";
> -        Group = "karakeep";
> -        ExecStart = "${cfg.package}/lib/karakeep/start-workers";
> -        StateDirectory = "karakeep";
> -        EnvironmentFile = environmentFiles;
> -        PrivateTmp = "yes";
> +      services.karakeep.environmentFiles = [

What happens when the user also sets `environmentFiles`? We should have `/var/lib/karakeep/settings.env` always be the first option in this list. Later environment files should override previous ones.
