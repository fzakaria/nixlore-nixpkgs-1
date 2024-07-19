From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] argyllcms: refactor and fix build on darwin
Date: Fri, 19 Jul 2024 08:56:51 +0000
Message-ID: <327321.rc1684074132@nixpkgs.nixlore.dev>
In-Reply-To: <327321.patch.ce54abfe00b1@nixpkgs.nixlore.dev>
References: <327321@nixpkgs.nixlore.dev> <327321.patch.ce54abfe00b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327321#discussion_r1684074132
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/argyllcms/default.nix b/pkgs/tools/graphics/argyllcms/default.nix
> @@ -25,109 +101,60 @@ stdenv.mkDerivation rec {
> [...]
> +        LINKFLAGS += -ldl -lrt ${commonLinkFlags} ;
> +        GUILINKFLAGS = -lX11 -lXext -lXxf86vm -lXinerama -lXrandr -lXau -lXdmcp -lXss ;
> +      ''}
> +
> +      ${lib.optionalString stdenv.isDarwin ''
> +        LINKFLAGS += ${commonLinkFlags} ;
> +      ''}
> +    '';

How about the following? To my eyes this appears more readable (might be a personal preference though…)
```suggestion
    '' +  lib.optionalString stdenv.isLinux ''
      LINKFLAGS = ${lib.concatMapStringsSep " " (dep: "-L${lib.getOutput "lib" dep}/lib") buildInputs} ;
      LINKFLAGS += -ldl -lrt ${commonLinkFlags} ;
      GUILINKFLAGS = -lX11 -lXext -lXxf86vm -lXinerama -lXrandr -lXau -lXdmcp -lXss ;
    '' + lib.optionalString stdenv.isDarwin ''
        LINKFLAGS += ${commonLinkFlags} ;
    '';
```
