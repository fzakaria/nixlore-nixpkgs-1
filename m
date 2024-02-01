From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: add lower version bound constraint to avoid applying it to older PHP versions.
Date: Thu, 01 Feb 2024 09:53:12 +0000
Message-ID: <285511.rc1474146533@nixpkgs.nixlore.dev>
In-Reply-To: <285511.rc1474141457@nixpkgs.nixlore.dev>
References: <285511@nixpkgs.nixlore.dev> <285511.rc1474141457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285511#discussion_r1474146533
X-GitHub-Login: drupol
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

I believe this is a compromise. When applying a patch, we should clearly know for which version (upper and lower bounds) it should be applied. In this particular case, I don't think this is an issue, but in projects like `fossar/nix-phps` which is aiming at maintaining old PHP versions alive, this is a huge problem. It's also an issue if we try to compile PHP 8.0.x from sources (_it is possible now very easily_), it would immediately fail.
