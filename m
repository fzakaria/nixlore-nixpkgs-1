From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services.paperless: add extra files OCR
Date: Sat, 03 May 2025 16:36:47 +0000
Message-ID: <396946.rc2072425966@nixpkgs.nixlore.dev>
In-Reply-To: <396946.patch.88e40e42ef19@nixpkgs.nixlore.dev>
References: <396946@nixpkgs.nixlore.dev> <396946.patch.88e40e42ef19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396946#discussion_r2072425966
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -571,6 +585,17 @@ in
>              gid = config.ids.gids.paperless;
>            };
>          };
> +
> +        services.gotenberg = lib.mkIf cfg.configureTika {
> +          enable = true;
> +          chromium.disableJavascript = true;
> +          extraArgs = [ "--chromium-allow-list=file:///tmp/.*" ];

```suggestion
					# https://github.com/paperless-ngx/paperless-ngx/blob/v2.15.3/docker/compose/docker-compose.sqlite-tika.yml#L64-L69
          chromium.disableJavascript = true;
          extraArgs = [ "--chromium-allow-list=file:///tmp/.*" ];
```

I think it is helpful to comment where we got this information from. Because apparently we are clueless about gotenberg and the combined paperless upstream isn't.
