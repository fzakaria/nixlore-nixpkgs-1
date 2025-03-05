From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] element-{web,desktop}: 1.11.91 -> 1.11.95
Date: Wed, 05 Mar 2025 02:31:15 +0000
Message-ID: <381196.rc1980584167@nixpkgs.nixlore.dev>
In-Reply-To: <381196.patch.1a5f1ddb7113@nixpkgs.nixlore.dev>
References: <381196@nixpkgs.nixlore.dev> <381196.patch.1a5f1ddb7113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381196#discussion_r1980584167
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/element-desktop/package.nix b/pkgs/by-name/el/element-desktop/package.nix
> @@ -42,29 +42,34 @@ stdenv.mkDerivation (
> [...]
> -      export HOME=$(mktemp -d)
> -      yarn config --offline set yarn-offline-mirror $offlineCache
> -      fixup-yarn-lock yarn.lock
> -      yarn install --offline --frozen-lockfile --ignore-platform --ignore-scripts --no-progress --non-interactive
> -      patchShebangs node_modules/
> +      mkdir -p node_modules/
> +      cp -r $offlineCache/node_modules/* node_modules/
> +      sed -i 's/matrix-gen-i18n/node node_modules\/matrix-web-i18n\/scripts\/gen-i18n.js/gi' package.json

We should use substituteInPlace with --replace-fail to notice when this no longer matches.
