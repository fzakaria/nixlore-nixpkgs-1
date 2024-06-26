From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebox: init at 0.13.0; nixos/homebox: init
Date: Wed, 26 Jun 2024 19:12:26 +0000
Message-ID: <320060.rc1655399067@nixpkgs.nixlore.dev>
In-Reply-To: <320060.rc1654972554@nixpkgs.nixlore.dev>
References: <320060@nixpkgs.nixlore.dev> <320060.rc1654972554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320060#discussion_r1655399067
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/homebox/package.nix b/pkgs/by-name/ho/homebox/package.nix
> @@ -0,0 +1,145 @@
> [...]
> +
> +    installPhase = ''
> +      export HOME=$(mktemp -d)
> +      pnpm config set store-dir $out
> +      # This version of the package has different versions of esbuild as a dependency.
> +      # You can use the command below to get esbuild binaries for a specific platform and calculate hashes for that platforms. (linux, darwin for os, and x86, arm64, ia32 for cpu)
> +      # cat package.json | jq '.pnpm.supportedArchitectures += { "os": ["linux"], "cpu": ["arm64"] }' | sponge package.json
> +      pnpm install --frozen-lockfile --ignore-script

While I was able to use the helper, and it made some things easier, the package needs `pnpm install` to be called with the `--shamefully-hoist` option, which the helper does not. My solution is to call install again with the needed option, which does work, but now we install the pnpm deps twice. Is there any solution to avoid this or is it fine?
