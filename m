From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services.paperless: add extra files OCR
Date: Wed, 09 Apr 2025 20:00:41 +0000
Message-ID: <396946.rc2036061237@nixpkgs.nixlore.dev>
In-Reply-To: <396946.patch.88e40e42ef19@nixpkgs.nixlore.dev>
References: <396946@nixpkgs.nixlore.dev> <396946.patch.88e40e42ef19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396946#discussion_r2036061237
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -377,12 +385,17 @@ in
> [...]
> +            PAPERLESS_DBHOST = "/run/postgresql";
> +            PAPERLESS_DBNAME = "paperless";
> +            PAPERLESS_DBUSER = "paperless";
> +          }
> +          // lib.mkIf cfg.enableExtraFilesOCR {
> +            PAPERLESS_GOTENBERG_ENABLED = true;
> +            PAPERLESS_TIKA_ENABLED = true;
> +          };

```suggestion
        services.paperless.settings = lib.mkMerge [
          (lib.mkIf cfg.database.createLocally {
            PAPERLESS_DBENGINE = "postgresql";
            PAPERLESS_DBHOST = "/run/postgresql";
            PAPERLESS_DBNAME = "paperless";
            PAPERLESS_DBUSER = "paperless";
          })
          (lib.mkIf cfg.enableExtraFilesOCR {
            PAPERLESS_GOTENBERG_ENABLED = true;
            PAPERLESS_TIKA_ENABLED = true;
          })
        ];
```
