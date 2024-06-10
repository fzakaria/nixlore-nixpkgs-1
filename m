From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/phpfpm: Change phpOptions to structural options
Date: Mon, 10 Jun 2024 17:11:56 +0000
Message-ID: <318740.rc1633579245@nixpkgs.nixlore.dev>
In-Reply-To: <318740.patch.86c99622fd7b@nixpkgs.nixlore.dev>
References: <318740@nixpkgs.nixlore.dev> <318740.patch.86c99622fd7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318740#discussion_r1633579245
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/zabbix.nix b/nixos/modules/services/web-apps/zabbix.nix
> @@ -174,23 +174,23 @@ in
> [...]
> -        always_populate_raw_post_data = -1
> +        memory_limit = "128M";
> +        post_max_size = "16M";
> +        upload_max_filesize = "2M";
> +        max_execution_time = 300;
> +        max_input_time = 300;
> +        session.auto_start = 0;
> +        mbstring.func_overload = 0;

```suggestion
        "session.auto_start" = 0;
        "mbstring.func_overload" = 0;
```
