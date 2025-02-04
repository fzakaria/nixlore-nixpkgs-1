From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nocodb: init
Date: Tue, 04 Feb 2025 12:35:33 +0000
Message-ID: <378544.rc1941085628@nixpkgs.nixlore.dev>
In-Reply-To: <378544.patch.a1703b181969@nixpkgs.nixlore.dev>
References: <378544@nixpkgs.nixlore.dev> <378544.patch.a1703b181969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378544#discussion_r1941085628
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nocodb/package.nix b/pkgs/by-name/no/nocodb/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +        --filter=nocodb \
> +        --frozen-lockfile
> +    # nodejs 22.11.0 -> 22.12.0 broke pnpm rebuild somehow, so let's do it manaully
> +    # pnpm rebuild -r --verbose --reporter=append-only
> +    for package in $(find -L packages/nocodb/node_modules -name binding.gyp -type f); do
> +        cd "$(dirname "$package")"
> +        node-gyp rebuild
> +        cd -

```suggestion
      --offline \
      --prod \
      --ignore-scripts \
      --filter=nocodb \
      --frozen-lockfile
    # nodejs 22.11.0 -> 22.12.0 broke pnpm rebuild somehow, so let's do it manaully
    # pnpm rebuild -r --verbose --reporter=append-only
    for package in $(find -L packages/nocodb/node_modules -name binding.gyp -type f); do
      cd "$(dirname "$package")"
      node-gyp rebuild
      cd -
```
we use two spaces in nix files also for shell code
