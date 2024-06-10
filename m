From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/phpfpm: Change phpOptions to structural options
Date: Mon, 10 Jun 2024 15:53:27 +0000
Message-ID: <318740.rc1633483015@nixpkgs.nixlore.dev>
In-Reply-To: <318740.patch.86c99622fd7b@nixpkgs.nixlore.dev>
References: <318740@nixpkgs.nixlore.dev> <318740.patch.86c99622fd7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318740#discussion_r1633483015
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/librenms.nix b/nixos/modules/services/monitoring/librenms.nix
> @@ -10,12 +10,12 @@ let
> [...]
> -    upload_max_filesize = 100M
> -    date.timezone = "${config.time.timeZone}"
> -  '';
> +  phpOptions = {
> +    log_errors = "on";
> +    post_max_size = "100M";
> +    upload_max_filesize = "100M";
> +    date.timezone = config.time.timeZone;

```suggestion
    "date.timezone" = config.time.timeZone;
```
