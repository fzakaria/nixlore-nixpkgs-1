From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: simplify handling of some *Phases in setup hooks
Date: Fri, 06 Dec 2024 07:14:51 +0000
Message-ID: <360450.rc1872705226@nixpkgs.nixlore.dev>
In-Reply-To: <360450.rc1872324601@nixpkgs.nixlore.dev>
References: <360450@nixpkgs.nixlore.dev> <360450.rc1872324601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360450#discussion_r1872705226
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

> Is it guaranteed that glibPostInstallHook will run after the postInstall passed to mkDerivation?

Yes. The derivation's `postInstall` always runs first.
