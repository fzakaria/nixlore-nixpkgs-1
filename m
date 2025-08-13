From: "dmitmel" <dmitmel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: Add option for non-compressed 3D libraries
Date: Wed, 13 Aug 2025 20:57:19 +0000
Message-ID: <410513.rc2274610612@nixpkgs.nixlore.dev>
In-Reply-To: <410513.rc2274599803@nixpkgs.nixlore.dev>
References: <410513@nixpkgs.nixlore.dev> <410513.rc2274599803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410513#discussion_r2274610612
X-GitHub-Login: dmitmel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/libraries.nix b/pkgs/applications/science/electronics/kicad/libraries.nix
> @@ -24,9 +26,16 @@ let
> [...]
>  
> -      postInstall = lib.optional (name == "packages3d") ''
> -        find $out -type f -name '*.step' | parallel 'stepreduce {} {} && zip -9 {.}.stpZ {} && rm {}'
> -      '';
> +      postInstall = lib.optionalString (name == "packages3d") (
> +        lib.concatStringsSep "\n" (
> +          lib.optional (with3dCompressed && !with3d) ''
> +            find $out -type f -name '*.step' | parallel 'stepreduce {} {} && zip -9 {.}.stpZ {} && rm {}'

Oh and also, the package `kicad.libraries.packages3d` is always included when `with3d` is `true`, so there is no need to check it here.
