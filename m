From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sat, 16 Dec 2023 03:38:24 +0000
Message-ID: <272380.rc1428666607@nixpkgs.nixlore.dev>
In-Reply-To: <272380.r1785114769@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.r1785114769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1428666607
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/gradle/update-deps.nix b/pkgs/build-support/gradle/update-deps.nix
> @@ -0,0 +1,154 @@
> [...]
> +    attrPath=${lib.escapeShellArg attrPath}
> +    [[ -n "$attrPath" ]] || attrPath="$1"
> +    [[ -n "$attrPath" ]] || attrPath="$UPDATE_NIX_ATTR_PATH"
> +    [[ -n "$attrPath" ]] || (echo "Set UPDATE_NIX_ATTR_PATH or pass attr path as the first argument!" && exit 1)
> +  ''}
> +  outPath="${
> +    # if this is an absolute path in nix store, use path relative to the output root
> +    if lib.hasPrefix "/nix/store/" (toString depsPath)

```suggestion
    if lib.hasPrefix builtins.storeDir (toString depsPath)
```
