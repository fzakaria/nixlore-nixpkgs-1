From: "tetov" <tetov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] karakeep: module tweaks and added module test
Date: Sun, 08 Jun 2025 19:25:17 +0000
Message-ID: <412414.rc2134804864@nixpkgs.nixlore.dev>
In-Reply-To: <412414.rc2125097338@nixpkgs.nixlore.dev>
References: <412414@nixpkgs.nixlore.dev> <412414.rc2125097338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412414#discussion_r2134804864
X-GitHub-Login: tetov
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

> [EnvironmentFile=](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#EnvironmentFile=)
> [...]
> Settings from these files override settings made with Environment=. If the same variable is set twice from these files, the files will be read in the order they are specified and the later setting will override the earlier setting.

So mkBefore then :)
