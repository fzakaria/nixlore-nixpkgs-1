From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] creek: 0.4.2 -> 0.4.3
Date: Wed, 16 Apr 2025 06:55:17 +0000
Message-ID: <398022.rc2046213164@nixpkgs.nixlore.dev>
In-Reply-To: <398022.rc2041076095@nixpkgs.nixlore.dev>
References: <398022@nixpkgs.nixlore.dev> <398022.rc2041076095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398022#discussion_r2046213164
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/creek/package.nix b/pkgs/by-name/cr/creek/package.nix
> @@ -12,43 +12,44 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "nmeum";
>      repo = "creek";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-3Q690DEMgPqURTHKzJwH5iVyTLvgYqNpxuwAEV+/Lyw=";
> +    hash = "sha256-5TANQt/VWafm6Lj4dYViiK0IMy/chGr/Gzq0S66HZqI=";
>    };

Oh, you do need both, actually :wink: 

1. `depsBuildBuild`'s pkg-config is required to find wayland-scanner
2. `nativeBuildInputs`'s pkg-config is required to find wayland-protocols

As for why, perhaps it helps to know that "nativeBuildInputs" would be called `depsBuildHost` in the generalized naming scheme.
`depsXY` specify packages that run on X and "target" Y in some way.
So `depsBuildBuild`'s pkg-config will know about the build platform (to get wayland-scanner, here), and `depsBuildHost`'s pkg-config will know about the host platform's libraries (to find wayland-protocols, here).

But this whole distinction is thrown out of the window (by default) for native builds. The default `strictDeps = false;` essentially merges nativeBuildInputs and buildInputs into one big pile. Leading to lots of trivially-fixed failures when trying to cross-compile.
