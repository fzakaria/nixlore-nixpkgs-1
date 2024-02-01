From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: add lower version bound constraint to avoid applying it to older PHP versions.
Date: Thu, 01 Feb 2024 09:51:36 +0000
Message-ID: <285511.rc1474143645@nixpkgs.nixlore.dev>
In-Reply-To: <285511.rc1474141457@nixpkgs.nixlore.dev>
References: <285511@nixpkgs.nixlore.dev> <285511.rc1474141457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285511#discussion_r1474143645
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -370,7 +370,8 @@ lib.makeScope pkgs.newScope (self: with self; {
>            configureFlags = [
>              "--enable-dom"
>            ];
> -          patches = lib.optionals (lib.versionOlder php.version "8.2.14") [
> +          # Add a PHP lower version bound constraint to avoid applying the patch on older PHP versions.
> +          patches = lib.optionals (lib.versionOlder php.version "8.2.14" && lib.versionAtLeast php.version "8.1") [

Or at least that was my assumption in the past, in the end it is up to PHP maintainers. Maybe they are okay with that.
