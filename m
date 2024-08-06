From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Tue, 06 Aug 2024 19:49:52 +0000
Message-ID: <332699.rc1706034321@nixpkgs.nixlore.dev>
In-Reply-To: <332699@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1706034321
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taler-wallet-core/package.nix b/pkgs/by-name/ta/taler-wallet-core/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +  # script which is disallowed.
> +  # Adapted from mkYarnModules.
> +  preBuild = ''
> +    for f in $(find -path '*/node_modules/better-sqlite3' -type d); do
> +      (cd "$f" && (
> +      npm run build-release --offline --nodedir="${nodeSources}"
> +      find build -type f -exec \
> +        ${removeReferencesTo}/bin/remove-references-to \

```suggestion
        ${lib.getExe removeReferencesTo} \
```
