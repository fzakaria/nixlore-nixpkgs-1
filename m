From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] psysh: 0.11.21 -> 0.12.3 + build-support/php: update
Date: Fri, 03 May 2024 07:26:16 +0000
Message-ID: <308608.rc1588834153@nixpkgs.nixlore.dev>
In-Reply-To: <308608.patch.47bfa0e5ece3@nixpkgs.nixlore.dev>
References: <308608@nixpkgs.nixlore.dev> <308608.patch.47bfa0e5ece3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308608#discussion_r1588834153
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/psysh/default.nix b/pkgs/development/php-packages/psysh/default.nix
> @@ -16,7 +16,18 @@ php.buildComposerProject (finalAttrs: {
> [...]
> -  vendorHash = "";
> +
> +  composerRepository = {
> +    preBuild = ''
> +      setComposeRootVersion
> +      composer config platform.php 7.4
> +      composer require --no-update symfony/polyfill-iconv symfony/polyfill-mbstring
> +      composer require --no-update --dev roave/security-advisories:dev-latest

Actually, this is not reproducible, is it? The hash would change over time since the lockfile is included in the output.
