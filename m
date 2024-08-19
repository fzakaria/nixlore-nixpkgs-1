From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] treewide: support structuredAttrs in setup hooks (part 2)
Date: Mon, 19 Aug 2024 19:16:05 +0000
Message-ID: <335666.rc1722240165@nixpkgs.nixlore.dev>
In-Reply-To: <335666.rc1721509710@nixpkgs.nixlore.dev>
References: <335666@nixpkgs.nixlore.dev> <335666.rc1721509710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335666#discussion_r1722240165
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

One more note: The `: ${var:=default}` pattern is used in other setup hooks already, for example in `cmake`. So my vote would be to... just use it that way, too.
