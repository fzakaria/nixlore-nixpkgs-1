From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Mon, 08 Jul 2024 00:02:33 +0000
Message-ID: <272380.rc1667797060@nixpkgs.nixlore.dev>
In-Reply-To: <272380.rc1667762905@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.rc1667762905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1667797060
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mindustry/default.nix b/pkgs/games/mindustry/default.nix
> @@ -167,33 +150,26 @@ stdenv.mkDerivation rec {
> [...]
>    '' + optionalString enableClient ''
> -
>      pushd ../Arc
> -    gradle --offline --no-daemon jnigenBuild -Pbuildversion=${buildVersion}
> -    gradle --offline --no-daemon jnigenJarNativesDesktop -Pbuildversion=${buildVersion}
> +    gradle jnigenBuild
> +    gradle jnigenJarNativesDesktop
>      glewlib=${lib.getLib selectedGlew}/lib/libGLEW.so

dist:desktop and dist:server also build all of the subtasks, so I don't really think so
