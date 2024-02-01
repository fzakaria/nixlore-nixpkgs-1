From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: add lower version bound constraint to avoid applying it to older PHP versions.
Date: Thu, 01 Feb 2024 09:50:10 +0000
Message-ID: <285511.rc1474141457@nixpkgs.nixlore.dev>
In-Reply-To: <285511.patch.6a6c83c13899@nixpkgs.nixlore.dev>
References: <285511@nixpkgs.nixlore.dev> <285511.patch.6a6c83c13899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285511#discussion_r1474141457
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

We generally do not want to care about versions not in NIxpkgs to make maintenance easier.
