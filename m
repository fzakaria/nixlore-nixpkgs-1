From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] peertube: 5.2.1 -> 6.0.3
Date: Sat, 16 Dec 2023 18:37:21 +0000
Message-ID: <273769.rc1428883839@nixpkgs.nixlore.dev>
In-Reply-To: <273769.patch.937220442c4c@nixpkgs.nixlore.dev>
References: <273769@nixpkgs.nixlore.dev> <273769.patch.937220442c4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273769#discussion_r1428883839
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
> @@ -488,6 +488,11 @@ in {
>  
>      services.nginx = lib.mkIf cfg.configureNginx {
>        enable = true;
> +      upstreams = {
> +        "backend-peertube" = {
> +          servers = { "127.0.0.1:${toString cfg.listenHttp}" = { fail_timeout = "0"; }; };
> +        };
> +      };

```suggestion
      upstreams."backend-peertube".servers = {
        "127.0.0.1:${toString cfg.listenHttp}".fail_timeout = "0";
      };
```

nit

not sure if we should set keepalive here
