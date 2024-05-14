From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/formats: add generator for PHP config files
Date: Tue, 14 May 2024 19:54:14 +0000
Message-ID: <311299.rc1600572264@nixpkgs.nixlore.dev>
In-Reply-To: <311299.patch.083f211783ca@nixpkgs.nixlore.dev>
References: <311299@nixpkgs.nixlore.dev> <311299.patch.083f211783ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311299#discussion_r1600572264
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -274,6 +274,70 @@ rec {
>  
>    };
>  
> +  # Format for defining configuration of some PHP services, that use "include 'config.php';" approach.
> +  php = {finalVariable ? null}: with lib; let

`with` with such a wide scope is considered an [anti-pattern](https://nix.dev/guides/best-practices#with-scopes) these days. And nested `with`s are just 🫠

Try using `let inherit (lib) specific functions that are needed; in` instead or just use the functions qualified – `lib.` prefix is not that long.
