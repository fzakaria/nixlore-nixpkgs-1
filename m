From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] treewide: support structuredAttrs in setup hooks (part 2)
Date: Tue, 20 Aug 2024 11:24:18 +0000
Message-ID: <335666.rc1723148832@nixpkgs.nixlore.dev>
In-Reply-To: <335666.rc1721509710@nixpkgs.nixlore.dev>
References: <335666@nixpkgs.nixlore.dev> <335666.rc1721509710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335666#discussion_r1723148832
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bm/bmake/setup-hook.sh b/pkgs/by-name/bm/bmake/setup-hook.sh
> @@ -42,11 +41,9 @@ bmakeCheckPhase() {
> [...]
>              ${enableParallelChecking:+-j${NIX_BUILD_CORES}}
>              SHELL="$SHELL"
> -            # Old bash empty array hack
> -            $makeFlags ${makeFlagsArray+"${makeFlagsArray[@]}"}
> -            ${checkFlags:-VERBOSE=y} ${checkFlagsArray+"${checkFlagsArray[@]}"}
> -            ${checkTarget}
>          )
> +        : "${checkFlags:=VERBOSE=y}"

How about just this?

```
if [[ ! -v checkFlags ]]; then
    local checkFlags="VERBOSE=y"
fi
concatTo flagsArray makeFlags makeFlagsArray checkFlags checkFlagsArray checkTarget
```

This is easier to read & understand, but still not too verbose, avoids the global scope, keeps the nice one-line `concatTo` intact.. I guess everyone would be happy with that?
