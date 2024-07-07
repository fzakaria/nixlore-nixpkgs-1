From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sun, 07 Jul 2024 20:49:11 +0000
Message-ID: <272380.rc1667762788@nixpkgs.nixlore.dev>
In-Reply-To: <272380.patch.da8cbf47787a@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.patch.da8cbf47787a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1667762788
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mindustry/default.nix b/pkgs/games/mindustry/default.nix
> @@ -167,33 +150,26 @@ stdenv.mkDerivation rec {
> [...]
> +    gradle server:dist
>    '' + optionalString enableClient ''
> -
>      pushd ../Arc
> -    gradle --offline --no-daemon jnigenBuild -Pbuildversion=${buildVersion}
> -    gradle --offline --no-daemon jnigenJarNativesDesktop -Pbuildversion=${buildVersion}
> +    gradle jnigenBuild
> +    gradle jnigenJarNativesDesktop

It's a bit annoying that you have to use a custom buildPhase here. Though I guess that's an upstream issue as they should just do a proper multi-project gradle setup such that you can simply `gradle build Arc:jnigenBuild`.
