From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] famistudio: 4.2.1 -> 4.3.0
Date: Mon, 23 Dec 2024 11:20:01 +0000
Message-ID: <366804.rc1895634511@nixpkgs.nixlore.dev>
In-Reply-To: <366804.patch.5a7454f56436@nixpkgs.nixlore.dev>
References: <366804@nixpkgs.nixlore.dev> <366804.patch.5a7454f56436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366804#discussion_r1895634511
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/famistudio/update.sh b/pkgs/by-name/fa/famistudio/update.sh
> @@ -1,23 +1,8 @@
> [...]
> -if [[ "$1" != "--deps-only" ]]; then
> -    update-source-version famistudio "$new_version"
> -fi
> -
> -$(nix-build . -A famistudio.fetch-deps --no-out-link) "$deps_file"
> +prev_version=$(nix eval --raw -f. famistudio.version)
> +nix-update famistudio
> +[[ $(nix eval --raw -f. famistudio.version) == "$prev_version" ]] ||

```
 - famistudio-4.2.1: ERROR

--- SHOWING ERROR LOG FOR famistudio-4.2.1 ----------------------

these 4 paths will be fetched (3.82 MiB download, 12.86 MiB unpacked):
  /nix/store/yg6rqsl4p2d8q89jxmn6iaf9mdyfi2wv-git-lfs-3.5.1
  /nix/store/jwd07d730hdpkw71r73w1x3pl915zd0c-nix-2.24.10-dev
  /nix/store/k8p3rxcn0r7jl8ki8j9c96v05hi5zzcq-nix-prefetch-git
  /nix/store/v9bdjgm879dma5xjvh2kqmcx90rrr6ng-nix-update-1.7.0
copying path '/nix/store/jwd07d730hdpkw71r73w1x3pl915zd0c-nix-2.24.10-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/yg6rqsl4p2d8q89jxmn6iaf9mdyfi2wv-git-lfs-3.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/k8p3rxcn0r7jl8ki8j9c96v05hi5zzcq-nix-prefetch-git' from 'https://cache.nixos.org'...
copying path '/nix/store/v9bdjgm879dma5xjvh2kqmcx90rrr6ng-nix-update-1.7.0' from 'https://cache.nixos.org'...
error: experimental Nix feature 'nix-command' is disabled; add '--extra-experimental-features nix-command' to enable it
```

```suggestion
prev_version=$(nix --extra-experimental-features nix-command eval --raw -f. famistudio.version)
nix-update famistudio
[[ $(nix --extra-experimental-features nix-command eval --raw -f. famistudio.version) == "$prev_version" ]] ||
```

But I think we should just drop this custom script altogether now and use `_experimental-update-script-combinators.sequence` with `gitUpdater` and `finalAttrs.passthru.fetch-deps`:
```nix
  passthru.updateScript = _experimental-update-script-combinators.sequence [
      (gitUpdater { }).command
      (finalAttrs.passthru.fetch-deps)
  ];
```
