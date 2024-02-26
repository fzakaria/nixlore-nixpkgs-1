From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler: no dynamic way without enableShared
Date: Mon, 26 Feb 2024 11:28:33 +0000
Message-ID: <288103.rc1502456705@nixpkgs.nixlore.dev>
In-Reply-To: <288103.rc1502433255@nixpkgs.nixlore.dev>
References: <288103@nixpkgs.nixlore.dev> <288103.rc1502433255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288103#discussion_r1502456705
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.7.nix b/pkgs/development/compilers/ghc/8.10.7.nix
> @@ -99,11 +99,14 @@ let
> [...]
> +    GhcLibWays += p
> +  '' + lib.optionalString enableShared ''
> +    GhcLibWays += dyn
>    '' + lib.optionalString (targetPlatform != hostPlatform) ''
>      Stage1Only = ${if targetPlatform.system == hostPlatform.system then "NO" else "YES"}
>      CrossCompilePrefix = ${targetPrefix}
> -  '' + lib.optionalString (!enableProfiledLibs) ''
> -    GhcLibWays = "v dyn"

Ah, right. So the default for GhcLibWays is `v p dyn` - at least that's what I understood when I wrote this code. So the old way of disabling profiled libs was to "take `p` away", which resulted in setting it to `v dyn`.

But this also resulted in having `dyn` all the time - no matter what `enableShared` looks like.

But now that you asked, I looked this up again in the GHC repo and found this:

https://gitlab.haskell.org/ghc/ghc/-/blob/ghc-9.4.8-release/mk/config.mk.in#L207-221

Essentially, the config.mk.in script will already build `GhcLibWays` dependent on `DYNAMIC_GHC_PROGRAMS`. But we don't use that, because we override `GhcLibWays` entirely.

I assume, this means:
- Building with `enableShared = false`, but `enableProfiledLibs = true` would already work as expected and result in only `v p`.
- It's only the `enableShared = false`, `enableProfiledLibs = false` case that seems to be broken.
- It might be much better to just use the `BUILD_PROF_LIBS` flag which is mentioned in the snippet cited above to disable when `enableProfiledLibs = false`. This way we would not override the decision made by config.mk.in depending on `DYNAMIC_GHC_PROGRAMS`.

If this indeed can be simplified like that, this should also cause much fewer rebuilds - only when `enabledProfiledLibs = false`, so certainly not for the default case.

Let me test this to confirm.
