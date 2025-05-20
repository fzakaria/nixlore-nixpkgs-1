From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davis: pin to php83 because php84 broke imap
Date: Tue, 20 May 2025 16:03:27 +0000
Message-ID: <405607.rc2098349451@nixpkgs.nixlore.dev>
In-Reply-To: <405607.patch.c1bbd4cb879b@nixpkgs.nixlore.dev>
References: <405607@nixpkgs.nixlore.dev> <405607.patch.c1bbd4cb879b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405607#discussion_r2098349451
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/davis/package.nix b/pkgs/by-name/da/davis/package.nix
> @@ -1,11 +1,13 @@
> [...]
> +  php83,
>    nixosTests,
>  }:
>  
> -php.buildComposerProject2 (finalAttrs: {
> +# NOTE: davis does not support php 8.4 yet
> +#       https://github.com/tchapi/davis/issues/195
> +php83.buildComposerProject2 (finalAttrs: {

Referencing specific version of packages in implementation is not recommended. Favor referencing in the interface (or closer to the interface). See:
https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#changing-implicit-attribute-defaults
