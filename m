From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bookstack: 24.12.1 -> 25.05.1, nixos/bookstack: refactor, nixosTests.bookstack: init
Date: Tue, 18 Mar 2025 17:06:05 +0000
Message-ID: <389071.rc2001537173@nixpkgs.nixlore.dev>
In-Reply-To: <389071.patch.c75204d91186@nixpkgs.nixlore.dev>
References: <389071@nixpkgs.nixlore.dev> <389071.patch.c75204d91186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389071#discussion_r2001537173
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/bookstack.nix b/nixos/modules/services/web-apps/bookstack.nix
> @@ -215,238 +366,120 @@ in {
> [...]
> +              extraConfig = ''
> +                sendfile off;
> +              '';
> +            };
> +            "~ \\.php$".extraConfig = ''
> +              include ${config.services.nginx.package}/conf/fastcgi_params ;
> +              fastcgi_param SCRIPT_FILENAME $request_filename;
> +              fastcgi_param modHeadersAvailable true; #Avoid sending the security headers twice

```suggestion
              fastcgi_param modHeadersAvailable true; # Avoid sending the security headers twice
```
