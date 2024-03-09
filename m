From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stargazer: add missing debugMode setting
Date: Sat, 09 Mar 2024 15:55:09 +0000
Message-ID: <282160.rc1518607335@nixpkgs.nixlore.dev>
In-Reply-To: <282160.patch.366147b86d7e@nixpkgs.nixlore.dev>
References: <282160@nixpkgs.nixlore.dev> <282160.patch.366147b86d7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282160#discussion_r1518607335
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/stargazer.nix b/nixos/modules/services/web-servers/stargazer.nix
> @@ -195,7 +201,7 @@ in
>        after = [ "network.target" ];
>        wantedBy = [ "multi-user.target" ];
>        serviceConfig = {
> -        ExecStart = "${pkgs.stargazer}/bin/stargazer ${configFile}";
> +        ExecStart = "${pkgs.stargazer}/bin/stargazer ${configFile} ${if cfg.debugMode then "-D" else ""}";

Could use `lib.optionalString` there.
