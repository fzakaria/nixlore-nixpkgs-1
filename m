From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filebrowser: init module
Date: Tue, 20 May 2025 10:01:21 +0000
Message-ID: <407981.rc2097554101@nixpkgs.nixlore.dev>
In-Reply-To: <407981.patch.d59ac790fd3c@nixpkgs.nixlore.dev>
References: <407981@nixpkgs.nixlore.dev> <407981.patch.d59ac790fd3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407981#discussion_r2097554101
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/filebrowser.nix b/nixos/modules/services/web-apps/filebrowser.nix
> @@ -0,0 +1,168 @@
> [...]
> +              '';
> +              type = types.path;
> +            };
> +
> +            cache-dir = lib.mkOption {
> +              default = if cfg.cacheDir != null then "/var/cache/${cfg.cacheDir}" else null;
> +              defaultText = lib.literalExpression ''
> +                if config.services.filebrowser.cacheDir != null then "/var/cache/''${config.services.filebrowser.cacheDir}" else null

```suggestion
                lib.optionalString (config.services.filebrowser.cacheDir != null) "/var/cache/''${config.services.filebrowser.cacheDir}"
```
