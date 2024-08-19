From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] treewide: support structuredAttrs in setup hooks (part 2)
Date: Mon, 19 Aug 2024 19:03:31 +0000
Message-ID: <335666.rc1722227995@nixpkgs.nixlore.dev>
In-Reply-To: <335666.rc1721509710@nixpkgs.nixlore.dev>
References: <335666@nixpkgs.nixlore.dev> <335666.rc1721509710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335666#discussion_r1722227995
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

> I don’t think this is affects anything, but we did not assign default value for `checkFlags` globally before this change.

So, this would only affect anything, if some later hook / phase was to use the same variable, but didn't want to use the same fallback / default value. I checked all of the cases where we're using this, which includes some cases which were already merged in the first PR: For none of them that seems to be the case. All of the variables are very targeted to the specific phase, mosty of them `<phase>Targets`.

> I’m not sure if this can be handled elegantly or whether if it has to be addressed at all. Perhaps

I don't like the verbosity of the if statement, because this is used in a few places already and will probably be used in more.

I guess it could be done with another helper like `concatToWithDefault flagsArray checkFlags VERBOSE=y`. Or alternatively, some *magic* solution like this:
```bash
local checkFlagsDefault="VERBOSE=y"
concatTo flagsArray makeFlags makeFlagsArray checkFlags checkFlagsArray checkTarget
```
And then teach `concatTo` to look for a `xxxDefault` variable, if `xxx` can't be found?
