From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] treewide: support structuredAttrs in setup hooks (part 2)
Date: Mon, 19 Aug 2024 09:47:14 +0000
Message-ID: <335666.rc1721509710@nixpkgs.nixlore.dev>
In-Reply-To: <335666.patch.f96e20895fbb@nixpkgs.nixlore.dev>
References: <335666@nixpkgs.nixlore.dev> <335666.patch.f96e20895fbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335666#discussion_r1721509710
X-GitHub-Login: tie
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

I don’t think this affects anything, but we did not assign default value for `checkFlags` globally before this change.

I’m not sure if this can be handled elegantly or whether if it has to be addressed at all. Perhaps
```bash
if [[ -v checkFlags ]]; then
    concatTo flagsArray checkFlags
else
    appendToVar flagsArray VERBOSE=y
fi
```
Same for other places where `${var:-default}` expansion was replaced with `${var:=default}` assignment.

Or set the default from `mkDerivation`. But that’s likely not viable for non-default hooks.

>[!NOTE]
>Open for discussion, not a suggestion for change, not blocking.
