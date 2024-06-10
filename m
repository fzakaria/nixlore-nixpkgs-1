From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/phpfpm: Change phpOptions to structural options
Date: Mon, 10 Jun 2024 17:10:39 +0000
Message-ID: <318740.rc1633577831@nixpkgs.nixlore.dev>
In-Reply-To: <318740.patch.86c99622fd7b@nixpkgs.nixlore.dev>
References: <318740@nixpkgs.nixlore.dev> <318740.patch.86c99622fd7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318740#discussion_r1633577831
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/zoneminder.nix b/nixos/modules/services/misc/zoneminder.nix
> @@ -285,9 +285,7 @@ in {
>            inherit user group;
>            phpPackage = pkgs.php.withExtensions (
>              { enabled, all }: enabled ++ [ all.apcu all.sysvsem ]);
> -          phpOptions = ''
> -            date.timezone = "${config.time.timeZone}"
> -          '';
> +          phpOptions.date.timezone = config.time.timeZone;

```suggestion
          phpOptions."date.timezone" = config.time.timeZone;
```
