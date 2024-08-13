From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php81: libxml 2.13 compatibility
Date: Tue, 13 Aug 2024 17:59:22 +0000
Message-ID: <334411.rc1715709997@nixpkgs.nixlore.dev>
In-Reply-To: <334411.patch.fa088a9477b3@nixpkgs.nixlore.dev>
References: <334411@nixpkgs.nixlore.dev> <334411.patch.fa088a9477b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334411#discussion_r1715709997
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -617,7 +623,20 @@ in {
>            configureFlags = [
>              "--enable-simplexml"
>            ];
> -          patches = lib.optionals (lib.versions.majorMinor php.version == "8.2" && lib.versionOlder php.version "8.2.22") [
> +          patches = lib.optionals (lib.versions.majorMinor php.version == "8.1") [
> +            (fetchpatch {

I like the idea of having comments before each patch so we know if we have to keep them or remove them at the next bump. Can you please add a single comment line like you did in pkgs/development/interpreters/php/8.1.nix ?
