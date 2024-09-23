From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefly-iii-data-importer: 1.5.5 -> 1.5.6
Date: Mon, 23 Sep 2024 06:51:02 +0000
Message-ID: <341746.rc1770844976@nixpkgs.nixlore.dev>
In-Reply-To: <341746.rc1770827710@nixpkgs.nixlore.dev>
References: <341746@nixpkgs.nixlore.dev> <341746.rc1770827710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341746#discussion_r1770844976
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefly-iii-data-importer/package.nix b/pkgs/by-name/fi/firefly-iii-data-importer/package.nix
> @@ -81,6 +81,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      ln -s ${dataDir}/cache $out/bootstrap/cache
>    '';
>  
> +  env.COMPOSER_MIRROR_PATH_REPOS = "1";

That said, it is set in `mkComposerRepository` ! https://github.com/NixOS/nixpkgs/blob/eaed87267b5f6e2700f84d86097bfcc95b533e2b/pkgs/build-support/php/builders/v1/build-composer-repository.nix#L107
