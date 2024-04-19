From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/php: add more `passthru` attributes
Date: Fri, 19 Apr 2024 10:43:39 +0000
Message-ID: <305256.rc1572183756@nixpkgs.nixlore.dev>
In-Reply-To: <305256.rc1572152226@nixpkgs.nixlore.dev>
References: <305256@nixpkgs.nixlore.dev> <305256.rc1572152226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305256#discussion_r1572183756
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/build-composer-project.nix b/pkgs/build-support/php/build-composer-project.nix
> @@ -66,13 +66,18 @@ let
>          inherit composer composer-local-repo-plugin;
>          inherit (finalAttrs) patches pname src vendorHash version;
>  
> +        php = phpDrv;

Yeah, it should be the default. `php` passes it to the `php.packages` scope:

https://github.com/NixOS/nixpkgs/blob/70721b691ca0b76314bf9f9fee8f9ee07490a33f/pkgs/development/interpreters/php/generic.nix#L92

which sets it as the `php` attribute:
https://github.com/NixOS/nixpkgs/blob/ee5ad6173a9d9c117af6240091ac19e46789f586/pkgs/top-level/php-packages.nix#L181

and scope’s `callPackage` will pass it to `buildComposerPackage`:
https://github.com/NixOS/nixpkgs/blob/ee5ad6173a9d9c117af6240091ac19e46789f586/pkgs/top-level/php-packages.nix#L57
