From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: create 127.0.0.1 alias for status page
Date: Wed, 23 Oct 2024 19:08:04 +0000
Message-ID: <349536.rc1813392068@nixpkgs.nixlore.dev>
In-Reply-To: <349536.patch.449a963b0e54@nixpkgs.nixlore.dev>
References: <349536@nixpkgs.nixlore.dev> <349536.patch.449a963b0e54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349536#discussion_r1813392068
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -1226,6 +1226,7 @@ in
>        ++ lib.optional cfg.recommendedZstdSettings pkgs.nginxModules.zstd;
>  
>      services.nginx.virtualHosts.localhost = mkIf cfg.statusPage {
> +      serverAliases = [ "127.0.0.1" ] ++ lib.optional config.networking.enableIPv6 "::1";

I had to do `[::1]` for it to work (for `curl 'http://[::1]/nginx_status'`).
