From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: create 127.0.0.1 alias for status page
Date: Fri, 18 Oct 2024 23:16:02 +0000
Message-ID: <349536.rc1807086853@nixpkgs.nixlore.dev>
In-Reply-To: <349536.patch.449a963b0e54@nixpkgs.nixlore.dev>
References: <349536@nixpkgs.nixlore.dev> <349536.patch.449a963b0e54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349536#discussion_r1807086853
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -1226,6 +1226,7 @@ in
>        ++ lib.optional cfg.recommendedZstdSettings pkgs.nginxModules.zstd;
>  
>      services.nginx.virtualHosts.localhost = mkIf cfg.statusPage {
> +      serverAliases = [ "127.0.0.1" ];

```suggestion
      serverAliases = [ "127.0.0.1" "::1" ];
```
or is localhost resolving to that?
