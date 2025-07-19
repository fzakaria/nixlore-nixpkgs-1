From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: fix paths to 3d models
Date: Sat, 19 Jul 2025 21:26:10 +0000
Message-ID: <424699.rc2217469190@nixpkgs.nixlore.dev>
In-Reply-To: <424699.patch.66b5d118cd8c@nixpkgs.nixlore.dev>
References: <424699@nixpkgs.nixlore.dev> <424699.patch.66b5d118cd8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424699#discussion_r2217469190
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/libraries.nix b/pkgs/applications/science/electronics/kicad/libraries.nix
> @@ -24,9 +24,13 @@ let
>            zip
>          ];
>  
> -      postInstall = lib.optional (name == "packages3d") ''
> -        find $out -type f -name '*.step' | parallel 'stepreduce {} {} && zip -9 {.}.stpZ {} && rm {}'
> -      '';
> +      postInstall =
> +        lib.optional (name == "packages3d") ''

Shouldn't both of those be lib.optionalString?
