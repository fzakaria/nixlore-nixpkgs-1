From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefly-iii: Streamlined Derivation
Date: Fri, 28 Jun 2024 15:19:23 +0000
Message-ID: <322199.rc1658909262@nixpkgs.nixlore.dev>
In-Reply-To: <322199.patch.42b1bc89a230@nixpkgs.nixlore.dev>
References: <322199@nixpkgs.nixlore.dev> <322199.patch.42b1bc89a230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322199#discussion_r1658909262
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefly-iii/package.nix b/pkgs/by-name/fi/firefly-iii/package.nix
> @@ -1,52 +1,84 @@
> [...]
> +  npmDeps = fetchNpmDeps {
> +    inherit src;
> +    name = "${pname}-npm-deps";
> +    hash = npmDepsHash;
> +  };
> +
> +  composerRepository = phpPackage.mkComposerRepository {
> +    composer = phpPackage.packages.composer-local-repo-plugin;

Are you sure about requiring this? Normally it should be automatically provided, see: https://github.com/drupol/nixpkgs/blob/d083aa788eb7c24c121ce2a2f9ca58350eaa7235/pkgs/build-support/php/builders/v1/build-composer-repository.nix#L25-L26
