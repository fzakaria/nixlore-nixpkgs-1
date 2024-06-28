From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefly-iii: Streamlined Derivation
Date: Fri, 28 Jun 2024 16:30:03 +0000
Message-ID: <322199.rc1658999105@nixpkgs.nixlore.dev>
In-Reply-To: <322199.rc1658909262@nixpkgs.nixlore.dev>
References: <322199@nixpkgs.nixlore.dev> <322199.rc1658909262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322199#discussion_r1658999105
X-GitHub-Login: savyajha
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

Fair enough. This is a remnant from back when I was trying to make this work. Changed!
