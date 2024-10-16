From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] komac: format, refactor and add version check hook
Date: Wed, 16 Oct 2024 02:20:29 +0000
Message-ID: <348876.rc1802241899@nixpkgs.nixlore.dev>
In-Reply-To: <348876.rc1802213176@nixpkgs.nixlore.dev>
References: <348876@nixpkgs.nixlore.dev> <348876.rc1802213176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348876#discussion_r1802241899
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/komac/package.nix b/pkgs/by-name/ko/komac/package.nix
> @@ -29,34 +32,47 @@ rustPlatform.buildRustPackage {
> [...]
> +    tests.version = testers.testVersion {
> +      inherit version;
> +
> +      package = komac;
> +      command = "komac --version";
> +    };
> +
> +    updateScript = nix-update-script { };

r-ryantm checks for repology and github releases without updateScript. It is good to have a updateScript to check for updates directly
