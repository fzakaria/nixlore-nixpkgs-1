From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: support structuredAttrs in setup hooks
Date: Fri, 09 Aug 2024 20:37:40 +0000
Message-ID: <318614.rc1712169254@nixpkgs.nixlore.dev>
In-Reply-To: <318614.rc1706102423@nixpkgs.nixlore.dev>
References: <318614@nixpkgs.nixlore.dev> <318614.rc1706102423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318614#discussion_r1712169254
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/ninja/setup-hook.sh b/pkgs/by-name/ni/ninja/setup-hook.sh
> @@ -62,25 +63,25 @@ ninjaInstallPhase() {
> [...]
>      echoCmd 'install flags' "${flagsArray[@]}"
>      TERM=dumb ninja "${flagsArray[@]}"
>  
>      runHook postInstall
>  }
>  
> -if [ -z "${dontUseNinjaBuild-}" -a -z "${buildPhase-}" ]; then
> +if [ -z "${dontUseNinjaBuild-}" ] && [ -z "${buildPhase-}" ]; then

Any difference?
