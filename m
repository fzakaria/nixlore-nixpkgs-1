From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/phpfpm: Change phpOptions to structural options
Date: Mon, 10 Jun 2024 15:54:46 +0000
Message-ID: <318740.rc1633484726@nixpkgs.nixlore.dev>
In-Reply-To: <318740.patch.86c99622fd7b@nixpkgs.nixlore.dev>
References: <318740@nixpkgs.nixlore.dev> <318740.patch.86c99622fd7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318740#discussion_r1633484726
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/moodle.nix b/nixos/modules/services/web-apps/moodle.nix
> @@ -224,11 +224,11 @@ in
> [...]
> -      phpOptions = ''
> -        zend_extension = opcache.so
> -        opcache.enable = 1
> -        max_input_vars = 5000
> -      '';
> +      phpOptions = {
> +        zend_extension = "opcache.so";
> +        opcache.enable = 1;

```suggestion
        "opcache.enable" = 1;
```
