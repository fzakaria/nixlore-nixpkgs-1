From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/ombi: add baseUrl option
Date: Tue, 06 Feb 2024 07:46:27 +0000
Message-ID: <284311.rc1479341856@nixpkgs.nixlore.dev>
In-Reply-To: <284311.patch.883d86fefaa8@nixpkgs.nixlore.dev>
References: <284311@nixpkgs.nixlore.dev> <284311.patch.883d86fefaa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284311#discussion_r1479341856
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ombi.nix b/nixos/modules/services/misc/ombi.nix
> @@ -59,7 +65,7 @@ in {
>          Type = "simple";
>          User = cfg.user;
>          Group = cfg.group;
> -        ExecStart = "${pkgs.ombi}/bin/Ombi --storage '${cfg.dataDir}' --host 'http://*:${toString cfg.port}'";
> +        ExecStart = "${pkgs.ombi}/bin/Ombi --storage '${cfg.dataDir}' --host 'http://*:${toString cfg.port}' --baseurl ${cfg.baseUrl}";

`${lib.getExe pkgs.ombi}` would be nice.
