From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: simplify handling of some *Phases in setup hooks
Date: Thu, 05 Dec 2024 23:56:22 +0000
Message-ID: <360450.rc1872340890@nixpkgs.nixlore.dev>
In-Reply-To: <360450.patch.2a887396513a@nixpkgs.nixlore.dev>
References: <360450@nixpkgs.nixlore.dev> <360450.patch.2a887396513a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360450#discussion_r1872340890
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gobject-introspection/setup-hook.sh b/pkgs/development/libraries/gobject-introspection/setup-hook.sh
> @@ -18,14 +18,7 @@ giDiscoverSelf() {
> [...]
> -# Until we have dependency mechanism in generic builder, we need to use this ugly hack.
> -if [[ " ${preFixupPhases:-} " =~ " gappsWrapperArgsHook " ]]; then
> -    preFixupPhases+=" "
> -    preFixupPhases="${preFixupPhases/ gappsWrapperArgsHook / giDiscoverSelf gappsWrapperArgsHook }"
> -else
> -    preFixupPhases+=" giDiscoverSelf"
> -fi
> +postInstallHooks+=(giDiscoverSelf)

I would say `preFixup` is the right place for setting variables used by `fixupPhase` so this is just changing one hack for another. Proper solution would be allowing hooks to depend on each other.

But this is probably only a cosmetic problem, as long as `giDiscoverSelf` still runs after `postInstall` passed to `mkDerivation`.
