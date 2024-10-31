From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: handle *Phases variables __structuredAttrs-agnostically (round 2)
Date: Thu, 31 Oct 2024 21:05:46 +0000
Message-ID: <352709.rc1825163403@nixpkgs.nixlore.dev>
In-Reply-To: <352709@nixpkgs.nixlore.dev>
References: <352709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352709#discussion_r1825163403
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

It seems like all uses of `replaceElement` follow the same `if ... then replace else append` pattern.

I wonder whether a function `appendToVarBefore var target value` would work better, which would insert right before `target` if that exists and otherwise appends to the end?

Would certainly remove some more repetition. But I can't estimate whether the code would be much more complex because of that.
