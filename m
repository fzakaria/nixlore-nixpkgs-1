From: "iopq" <iopq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] v2raya: add cliPackage option
Date: Thu, 15 Aug 2024 12:44:02 +0000
Message-ID: <319526.rc1718351020@nixpkgs.nixlore.dev>
In-Reply-To: <319526.rc1654962437@nixpkgs.nixlore.dev>
References: <319526@nixpkgs.nixlore.dev> <319526.rc1654962437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319526#discussion_r1718351020
X-GitHub-Login: iopq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/v2raya.nix b/nixos/modules/services/networking/v2raya.nix
> @@ -33,7 +44,7 @@ with lib;
>  
>          serviceConfig = {
>            User = "root";
> -          ExecStart = "${getExe pkgs.v2raya} --log-disable-timestamp";
> +          ExecStart = "${getExe (pkgs.v2raya.override { v2ray = config.services.v2raya.cliPackage; })} --log-disable-timestamp";

this doesn't do what you think it does, since the package is v2raya, not xray so this change will break the execstart
