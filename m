From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/castopod: updated nixos test and module
Date: Mon, 01 Apr 2024 07:06:26 +0000
Message-ID: <292835.rc1546033657@nixpkgs.nixlore.dev>
In-Reply-To: <292835.patch.1bd3ab39c4f6@nixpkgs.nixlore.dev>
References: <292835@nixpkgs.nixlore.dev> <292835.patch.1bd3ab39c4f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292835#discussion_r1546033657
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/castopod.nix b/nixos/modules/services/web-apps/castopod.nix
> @@ -142,13 +167,13 @@ in
> [...]
> -        # https://code.castopod.org/adaures/castopod/-/blob/main/docker/production/app/uploads.ini
> +        # https://code.castopod.org/adaures/castopod/-/blob/develop/docker/production/common/uploads.template.ini
>          file_uploads = On
>          memory_limit = 512M
> -        upload_max_filesize = 500M
> -        post_max_size = 512M
> +        upload_max_filesize = ${toString cfg.maxUploadSize}M
> +        post_max_size = ${toString cfg.maxUploadSize}M

```suggestion
        upload_max_filesize = ${cfg.maxUploadSize}
        post_max_size = ${cfg.maxUploadSize}
```
