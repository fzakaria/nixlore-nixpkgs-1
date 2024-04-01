From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/castopod: updated nixos test and module
Date: Mon, 01 Apr 2024 07:05:41 +0000
Message-ID: <292835.rc1546033186@nixpkgs.nixlore.dev>
In-Reply-To: <292835.patch.1bd3ab39c4f6@nixpkgs.nixlore.dev>
References: <292835@nixpkgs.nixlore.dev> <292835.patch.1bd3ab39c4f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292835#discussion_r1546033186
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/castopod.nix b/nixos/modules/services/web-apps/castopod.nix
> @@ -111,6 +123,19 @@ in
>            Options for Castopod's PHP pool. See the documentation on `php-fpm.conf` for details on configuration directives.
>          '';
>        };
> +      maxUploadSize = lib.mkOption {
> +        type = lib.types.int;
> +        default = 512;

```suggestion
        type = lib.types.str;
        default = "512M";
```

This is usually a string: https://search.nixos.org/options?channel=23.11&from=0&size=50&sort=relevance&type=packages&query=maxUploadSize
