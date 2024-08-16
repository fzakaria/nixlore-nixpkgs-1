From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] versionCheckHook: ignore echoed store paths
Date: Fri, 16 Aug 2024 18:17:24 +0000
Message-ID: <335142.rc1720164182@nixpkgs.nixlore.dev>
In-Reply-To: <335142.patch.393e96619403@nixpkgs.nixlore.dev>
References: <335142@nixpkgs.nixlore.dev> <335142.patch.393e96619403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335142#discussion_r1720164182
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/versionCheckHook/hook.sh b/pkgs/by-name/ve/versionCheckHook/hook.sh
> @@ -1,6 +1,12 @@
> [...]
>      local versionOutput
> -    versionOutput="$(env --chdir=/ --argv0="$(basename "$1")" --ignore-environment "$@" 2>&1 || true)"
> +    versionOutput="$(env \
> +        --chdir=/ \
> +        --argv0="$(basename "$1")" \
> +        --ignore-environment \
> +        "$@" 2>&1 \
> +        | sed -e 's|@storeDir@/[^/]*/|{{storeDir}}/|g' \

```suggestion
        | sed -e 's|@storeDir@/[^/ ]*/|{{storeDir}}/|g' \
```

I added the same tweak to mine
