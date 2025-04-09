From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services.paperless: add extra files OCR
Date: Wed, 09 Apr 2025 20:00:12 +0000
Message-ID: <396946.rc2036060704@nixpkgs.nixlore.dev>
In-Reply-To: <396946.patch.88e40e42ef19@nixpkgs.nixlore.dev>
References: <396946@nixpkgs.nixlore.dev> <396946.patch.88e40e42ef19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396946#discussion_r2036060704
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -571,6 +584,10 @@ in
>              gid = config.ids.gids.paperless;
>            };
>          };
> +
> +        services.gotenberg.enable = lib.mkIf cfg.enableExtraFilesOCR true;
> +        services.tika.enable = lib.mkIf cfg.enableExtraFilesOCR true;
> +        services.tika.enableOcr = lib.mkIf cfg.enableExtraFilesOCR true;

```suggestion
        services.gotenberg = lib.mkIf cfg.enableExtraFilesOCR {
          enable = true;
        };

        services.tika = lib.mkIf cfg.enableExtraFilesOCR {
          enable = true;
          enableOcr = true;
        };
```
In case we configure more options later one.
