From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: handle *Phases variables __structuredAttrs-agnostically (round 2)
Date: Sat, 02 Nov 2024 12:28:59 +0000
Message-ID: <352709.rc1826560768@nixpkgs.nixlore.dev>
In-Reply-To: <352709.r2411234446@nixpkgs.nixlore.dev>
References: <352709@nixpkgs.nixlore.dev> <352709.r2411234446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352709#discussion_r1826560768
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gobject-introspection/setup-hook.sh b/pkgs/development/libraries/gobject-introspection/setup-hook.sh
> @@ -20,11 +20,11 @@ giDiscoverSelf() {
> [...]
> -    preFixupPhases="${preFixupPhases/ gappsWrapperArgsHook / giDiscoverSelf gappsWrapperArgsHook }"
> +if [[ " ${preFixupPhases[*]:-} " =~ " gappsWrapperArgsHook " ]]; then
> +    # Insert giDiscoverSelf before gappsWrapperArgsHook
> +    replaceElement preFixupPhases gappsWrapperArgsHook giDiscoverSelf gappsWrapperArgsHook
>  else
> -    preFixupPhases+=" giDiscoverSelf"
> +    appendToVar preFixupPhases giDiscoverSelf
>  fi

It seems to me that we can equally move `giDiscoverSelf` to a `postInstallHook` - it just adds the installed location to the search path. More related to "post install" than "pre fixup" imho.

This will remove the whole hack here, too.
