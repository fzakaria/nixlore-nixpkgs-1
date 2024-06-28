From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astro-language-server: init at 2.10.0
Date: Fri, 28 Jun 2024 10:26:05 +0000
Message-ID: <309100.rc1658482711@nixpkgs.nixlore.dev>
In-Reply-To: <309100.patch.21c7157f9092@nixpkgs.nixlore.dev>
References: <309100@nixpkgs.nixlore.dev> <309100.patch.21c7157f9092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309100#discussion_r1658482711
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/astro-language-server/package.nix b/pkgs/by-name/as/astro-language-server/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +  preBuild = ''
> +    export HOME=$(mktemp -d)
> +    pnpm config set store-dir ${finalAttrs.pnpmDeps}
> +    pnpm config set recursive-install false
> +    pnpm config set package-manager-strict false
> +    pnpm config set dedupe-peer-dependents false
> +
> +    pnpm install --filter=@astrojs/language-server --offline --frozen-lockfile --no-optional --ignore-script

For sure `pnpm.configHook` will gain benefit if you could add arbitrary flags to it... What do you think about that @Scrumplex ?
