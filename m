From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/librenms: enableLocalBilling + memory limit for cronjobs
Date: Fri, 06 Dec 2024 10:33:01 +0000
Message-ID: <361153.rc1873011359@nixpkgs.nixlore.dev>
In-Reply-To: <361153.patch.7e2f76a187ee@nixpkgs.nixlore.dev>
References: <361153@nixpkgs.nixlore.dev> <361153.patch.7e2f76a187ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361153#discussion_r1873011359
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/librenms.nix b/nixos/modules/services/monitoring/librenms.nix
> @@ -14,6 +14,7 @@ let
>      log_errors = on
>      post_max_size = 100M
>      upload_max_filesize = 100M
> +    memory_limit = ${toString cfg.settings.php_memory_limit}M

```suggestion
    memory_limit = ${cfg.settings.php_memory_limit}
```
