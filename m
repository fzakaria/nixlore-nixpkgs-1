From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atuin: add services.atuin.package option
Date: Mon, 19 Feb 2024 08:47:04 +0000
Message-ID: <289754.rc1494193020@nixpkgs.nixlore.dev>
In-Reply-To: <289754.rc1493855424@nixpkgs.nixlore.dev>
References: <289754@nixpkgs.nixlore.dev> <289754.rc1493855424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289754#discussion_r1494193020
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/atuin.nix b/nixos/modules/services/misc/atuin.nix
> @@ -85,7 +87,7 @@ in
>        wantedBy = [ "multi-user.target" ];
>  
>        serviceConfig = {
> -        ExecStart = "${pkgs.atuin}/bin/atuin server start";
> +        ExecStart = "${cfg.package}/bin/atuin server start";

P.s. the reason I went with `${cfg.package}/bin/atuin` was because all the service modules I came across seemed to use that. Doing a rough `rg` count, the pattern `lib.getExe cfg.package` only occurs 68 times in nixpkgs, but `{cfg.package}/bin` occurs 470 times (total occurrences not files). I don't know if this is a potential target for a tree-wide replacement?
