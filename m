From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/phpfpm: Change phpOptions to structural options
Date: Mon, 10 Jun 2024 10:19:28 +0000
Message-ID: <318740.rc1633010408@nixpkgs.nixlore.dev>
In-Reply-To: <318740.r2107392905@nixpkgs.nixlore.dev>
References: <318740@nixpkgs.nixlore.dev> <318740.r2107392905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318740#discussion_r1633010408
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/php/pcre.nix b/nixos/tests/php/pcre.nix
> @@ -12,7 +12,7 @@ import ../make-test-python.nix ({ pkgs, lib, php, ... }: {
>        adminAddr = "please@dont.contact";
>        phpPackage = php;
>        enablePHP = true;
> -      phpOptions = "pcre.jit = true";
> +      phpOptions.pcre.jit = true;

are you sure this isn't supposed to be `phpOptions."pcre.jit" = true;`?
