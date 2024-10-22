From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: create 127.0.0.1 alias for status page
Date: Tue, 22 Oct 2024 17:04:29 +0000
Message-ID: <349536.rc1811094025@nixpkgs.nixlore.dev>
In-Reply-To: <349536.rc1807086853@nixpkgs.nixlore.dev>
References: <349536@nixpkgs.nixlore.dev> <349536.rc1807086853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349536#discussion_r1811094025
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -1226,6 +1226,7 @@ in
>        ++ lib.optional cfg.recommendedZstdSettings pkgs.nginxModules.zstd;
>  
>      services.nginx.virtualHosts.localhost = mkIf cfg.statusPage {
> +      serverAliases = [ "127.0.0.1" ];

I don't have IPv6 enabled so not sure but I've added an alias for it as well.
