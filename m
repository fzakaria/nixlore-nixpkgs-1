From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: handle *Phases variables __structuredAttrs-agnostically (round 2)
Date: Sat, 02 Nov 2024 11:12:20 +0000
Message-ID: <352709.rc1826548919@nixpkgs.nixlore.dev>
In-Reply-To: <352709.r2411234446@nixpkgs.nixlore.dev>
References: <352709@nixpkgs.nixlore.dev> <352709.r2411234446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352709#discussion_r1826548919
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

I looked into the specific case of `glib/setup-hook.sh`. It seems to me that in this case we should actually just make `glibPreFixupPhase` be `glibPostInstallHook` instead. What it does is really correcting the `glibPreInstallPhase` in case it didn't work.

This would make sure this will **always** run before `gappsWrapperArgsHook`.
