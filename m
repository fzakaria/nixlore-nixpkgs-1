From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/phpfpm: quote string config values
Date: Tue, 05 May 2026 12:26:17 +0000
Message-ID: <310616.rc3188369782@nixpkgs.nixlore.dev>
In-Reply-To: <310616.rc1597578124@nixpkgs.nixlore.dev>
References: <310616@nixpkgs.nixlore.dev> <310616.rc1597578124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310616#discussion_r3188369782
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/phpfpm/default.nix b/nixos/modules/services/web-servers/phpfpm/default.nix
> @@ -10,6 +10,8 @@ let
>    toStr = value:
>      if true == value then "yes"
>      else if false == value then "no"
> +    # escape according to https://www.php.net/manual/en/function.parse-ini-file.php
> +    else if isString value then ''"${escape [ "\"" "\\" "$" ] value}"''

I believe this is the code responsible for this behavior: https://github.com/php/php-src/blob/631c366f9f58c8ba4078a48d1f56187cfbf8e549/sapi/fpm/fpm/fpm_env.c#L171-L180

Seems like any value that starts with `$` will be replaced by the respective env variable (or empty string). There does not appear to be a way to escape this, so I'd say we can ignore this edge case.

It shows up properly with `php-fpm -y config.ini -tt`, so it's definitely a post-processing step.
