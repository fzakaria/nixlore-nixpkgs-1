From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sun, 07 Jul 2024 20:50:13 +0000
Message-ID: <272380.rc1667762905@nixpkgs.nixlore.dev>
In-Reply-To: <272380.patch.da8cbf47787a@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.patch.da8cbf47787a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1667762905
X-GitHub-Login: Atemu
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

OT but the rest of these feel like they should happen in install and/or fixup phases.
