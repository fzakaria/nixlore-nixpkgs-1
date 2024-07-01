From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefly-iii: Streamlined Derivation
Date: Mon, 01 Jul 2024 02:12:44 +0000
Message-ID: <322199.rc1660377386@nixpkgs.nixlore.dev>
In-Reply-To: <322199.rc1660240523@nixpkgs.nixlore.dev>
References: <322199@nixpkgs.nixlore.dev> <322199.rc1660240523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322199#discussion_r1660377386
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefly-iii/package.nix b/pkgs/by-name/fi/firefly-iii/package.nix
> @@ -1,52 +1,83 @@
> [...]
> +  buildInputs = [ phpPackage ];
> +
> +  nativeBuildInputs = [
> +    nodejs
> +    nodejs.python
> +    buildPackages.npmHooks.npmConfigHook
> +    phpPackage.composerHooks.composerInstallHook
> +    phpPackage.packages.composer-local-repo-plugin

Yup. Line 36 is required because this is not being called from within `php83.buildComposerProject`. This is what happens if I remove line 37.
```bash
> Executing composerInstallBuildHook
> Setting COMPOSER_ROOT_VERSION to 6.1.18
> /nix/store/ly81bxpvvnpgg7x71zrdfw2pvbakyvq3-composer-install-hook.sh/nix-support/setup-hook: line 86: composer: command not found
```
