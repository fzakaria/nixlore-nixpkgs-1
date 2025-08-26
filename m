From: "korken89" <korken89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: Add option for non-compressed 3D libraries
Date: Tue, 26 Aug 2025 15:45:25 +0000
Message-ID: <410513.rc2301422206@nixpkgs.nixlore.dev>
In-Reply-To: <410513.rc2274599803@nixpkgs.nixlore.dev>
References: <410513@nixpkgs.nixlore.dev> <410513.rc2274599803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410513#discussion_r2301422206
X-GitHub-Login: korken89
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

Hi, thanks for the review!

This line will do compression to `.stpZ` and then remove the `.step` file, it is the original line used today.
What I do is that I added a line that does not do the `rm` in case you want both `.stpZ` and `.step`.

An improvement to be made is to still do `stepreduce` when `with3dCompressed = false` and `with3d = true`.
