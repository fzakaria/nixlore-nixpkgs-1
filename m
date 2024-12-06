From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: simplify handling of some *Phases in setup hooks
Date: Fri, 06 Dec 2024 07:16:32 +0000
Message-ID: <360450.rc1872706651@nixpkgs.nixlore.dev>
In-Reply-To: <360450.rc1872324601@nixpkgs.nixlore.dev>
References: <360450@nixpkgs.nixlore.dev> <360450.rc1872324601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360450#discussion_r1872706651
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glib/setup-hook.sh b/pkgs/development/libraries/glib/setup-hook.sh
> @@ -24,11 +24,4 @@ glibPreFixupPhase() {
> [...]
> -# Until we have dependency mechanism in generic builder, we need to use this ugly hack.
> -if [[ " ${preFixupPhases:-} " =~ " gappsWrapperArgsHook " ]]; then
> -    preFixupPhases+=" "
> -    preFixupPhases="${preFixupPhases/ gappsWrapperArgsHook / glibPreFixupPhase gappsWrapperArgsHook }"
> -else
> -    preFixupPhases+=" glibPreFixupPhase"
> -fi
> +postInstallHooks+=(glibPostInstallHook)

> Oh, and also need to double check the hook does not run multiple times.

How do you see that potentially be different from before? Is there a different between phases and hooks that I am not aware of?
