From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astro-language-server: init at 2.10.0
Date: Sat, 29 Jun 2024 22:12:41 +0000
Message-ID: <309100.rc1660033083@nixpkgs.nixlore.dev>
In-Reply-To: <309100.rc1658477855@nixpkgs.nixlore.dev>
References: <309100@nixpkgs.nixlore.dev> <309100.rc1658477855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309100#discussion_r1660033083
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/astro-language-server/package.nix b/pkgs/by-name/as/astro-language-server/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +    # https://github.com/NixOS/nixpkgs/blob/de80f1eeac3152c5bbfb1f8891b6414d526bfc54/pkgs/by-name/po/pot/package.nix#L54
> +    installPhase = ''
> +      export HOME=$(mktemp -d)
> +      pnpm config set store-dir $out
> +      pnpm config set side-effects-cache false
> +      pnpm config set update-notifier false
> +      pnpm config set dedupe-peer-dependents false
> +      pnpm install --filter=@astrojs/language-server --frozen-lockfile --no-optional --ignore-script --force

> The filter thing is important, but also setting dedupe-peer-dependants above, which is required for this package to build properly.

Hmm it'd be nice to make `pnpm.fetchDeps` accept arguments that would allow to add arbitrarily such config options.. cc @Scrumplex
