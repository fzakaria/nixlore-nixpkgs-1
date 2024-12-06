From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: simplify handling of some *Phases in setup hooks
Date: Fri, 06 Dec 2024 22:50:17 +0000
Message-ID: <360450.rc1874094412@nixpkgs.nixlore.dev>
In-Reply-To: <360450.rc1872324601@nixpkgs.nixlore.dev>
References: <360450@nixpkgs.nixlore.dev> <360450.rc1872324601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360450#discussion_r1874094412
X-GitHub-Login: jtojnar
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

I am not sure. There were some issues where a hook would run many times ¿for every propagated copy of g-i?

Though I guess it is not the case here. Or if it is, at least it would not be a regression.
