From: "ImUrX" <ImUrX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services.paperless: add extra files OCR
Date: Fri, 02 May 2025 04:34:32 +0000
Message-ID: <396946.rc2071081911@nixpkgs.nixlore.dev>
In-Reply-To: <396946.patch.88e40e42ef19@nixpkgs.nixlore.dev>
References: <396946@nixpkgs.nixlore.dev> <396946.patch.88e40e42ef19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396946#discussion_r2071081911
X-GitHub-Login: ImUrX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -571,6 +585,15 @@ in
>              gid = config.ids.gids.paperless;
>            };
>          };
> +
> +        services.gotenberg = lib.mkIf cfg.configureTika {
> +          enable = true;

```suggestion
          enable = true;
          chromium.disableJavascript = true;
          extraArgs = [ "--chromium-allow-list=file:///tmp/.*" ];
```
maybe disable javascript and allow only local? its recommended by the [docker example in paperless](https://github.com/paperless-ngx/paperless-ngx/blob/main/docker/compose/docker-compose.sqlite-tika.yml#L64)
