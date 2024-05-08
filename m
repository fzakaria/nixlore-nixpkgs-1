From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astro-language-server: init at 2.10.0
Date: Wed, 08 May 2024 17:37:24 +0000
Message-ID: <309100.rc1594397290@nixpkgs.nixlore.dev>
In-Reply-To: <309100.rc1593995977@nixpkgs.nixlore.dev>
References: <309100@nixpkgs.nixlore.dev> <309100.rc1593995977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309100#discussion_r1594397290
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/astro-language-server/package.nix b/pkgs/by-name/as/astro-language-server/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +    export HOME=$(mktemp -d)
> +    pnpm config set store-dir ${finalAttrs.pnpm-deps}
> +    pnpm config set recursive-install false
> +    pnpm config set package-manager-strict false
> +
> +    chmod -R +w ../..
> +
> +    pnpm install --offline --frozen-lockfile --no-optional --ignore-script

With this change, I'm now getting a different error(https://gist.github.com/pyrox0/ccff2fc03c7821427cc48b82ffd90df9#file-build2-log), and I still can't figure out what's going on there. Any ideas?
