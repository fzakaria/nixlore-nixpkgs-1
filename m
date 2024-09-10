From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/teeworlds: add option `environmentFile` for injecting secrets
Date: Tue, 10 Sep 2024 09:44:00 +0000
Message-ID: <334590.rc1751628252@nixpkgs.nixlore.dev>
In-Reply-To: <334590.rc1751434751@nixpkgs.nixlore.dev>
References: <334590@nixpkgs.nixlore.dev> <334590.rc1751434751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334590#discussion_r1751628252
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/teeworlds.nix b/nixos/modules/services/games/teeworlds.nix
> @@ -383,7 +410,15 @@ in
>  
>        serviceConfig = {
>          DynamicUser = true;
> -        ExecStart = "${cfg.package}/bin/teeworlds_srv -f ${teeworldsConf}";
> +        RuntimeDirectory = "teeworlds";
> +        RuntimeDirectoryMode = "0700";
> +        EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;

Fixed in latest.
