From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: handle *Phases variables __structuredAttrs-agnostically (round 2)
Date: Fri, 01 Nov 2024 10:00:58 +0000
Message-ID: <352709.rc1825654972@nixpkgs.nixlore.dev>
In-Reply-To: <352709.rc1825163403@nixpkgs.nixlore.dev>
References: <352709@nixpkgs.nixlore.dev> <352709.rc1825163403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352709#discussion_r1825654972
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glib/setup-hook.sh b/pkgs/development/libraries/glib/setup-hook.sh
> @@ -26,9 +26,9 @@ glibPreFixupPhase() {
> [...]
> -    preFixupPhases="${preFixupPhases/ gappsWrapperArgsHook / glibPreFixupPhase gappsWrapperArgsHook }"
> +if [[ " ${preFixupPhases[*]:-} " =~ " gappsWrapperArgsHook " ]]; then
> +    # Insert glibPreFixupPhase before gappsWrapperArgsHook
> +    replaceElement preFixupPhases gappsWrapperArgsHook glibPreFixupPhase gappsWrapperArgsHook
>  else
> -    preFixupPhases+=" glibPreFixupPhase"
> +    appendToVar preFixupPhases glibPreFixupPhase
>  fi

I think "before" and "after" are better than "preceding" or so. We can probably omit the "append" fallback if we use the term "insert" - it's quite logical to fallback to appending, because:
- if you wanted to make sure X is before Y, you could just use `prependToVar .. X` - then X is upfront. \*
- but if you need a different function, then your goal is likely "as far back as possible, but before Y", so appending is the logical choice.

(The same could be applied to a "insert after" style function, which would fallback to prepending)

Since "insert to" is not a thing, but "insert into" is - how about `insertIntoVarBefore`?

\* Have we checked whether those cases could just be solved with a simple `prependToVar` instead, btw? It could be that the code before only used `+="..."`, which only allows appending, and nobody realized that `prependToVar` would just solve it easily?
