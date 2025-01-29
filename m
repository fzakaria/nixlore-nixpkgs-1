From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onlyoffice-documentserver: fix issue with broken nixos module
Date: Wed, 29 Jan 2025 10:27:56 +0000
Message-ID: <377619.rc1933624835@nixpkgs.nixlore.dev>
In-Reply-To: <377619.patch.5d693c6f0910@nixpkgs.nixlore.dev>
References: <377619@nixpkgs.nixlore.dev> <377619.patch.5d693c6f0910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377619#discussion_r1933624835
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onlyoffice-documentserver/package.nix b/pkgs/by-name/on/onlyoffice-documentserver/package.nix
> @@ -80,6 +80,8 @@ let
>            liberation_ttf_v1
>          ];
>  
> +        extraBuildCommands = "mkdir -p $out/var/{lib/onlyoffice,www} && cp -ar ${onlyoffice-documentserver}/var/www/* $out/var/www/";

```suggestion
        extraBuildCommands = ''
          mkdir -p $out/var/{lib/onlyoffice,www}
          cp -ar ${onlyoffice-documentserver}/var/www/* $out/var/www/
        '';
```
