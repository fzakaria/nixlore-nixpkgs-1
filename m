From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefly-iii: Streamlined Derivation
Date: Sun, 30 Jun 2024 19:45:12 +0000
Message-ID: <322199.rc1660240523@nixpkgs.nixlore.dev>
In-Reply-To: <322199.patch.42b1bc89a230@nixpkgs.nixlore.dev>
References: <322199@nixpkgs.nixlore.dev> <322199.patch.42b1bc89a230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322199#discussion_r1660240523
X-GitHub-Login: drupol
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

Is this also needed?
