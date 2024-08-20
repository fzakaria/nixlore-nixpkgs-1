From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] treewide: support structuredAttrs in setup hooks (part 2)
Date: Tue, 20 Aug 2024 11:54:53 +0000
Message-ID: <335666.rc1723184604@nixpkgs.nixlore.dev>
In-Reply-To: <335666.rc1721509710@nixpkgs.nixlore.dev>
References: <335666@nixpkgs.nixlore.dev> <335666.rc1721509710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335666#discussion_r1723184604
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

> Note that `local` variable is visible from child function calls, i.e. _post*_ hooks, but I don’t think that’s an issue.

Yes, it needs to be, otherwise it can't be used inside `concatTo`.
