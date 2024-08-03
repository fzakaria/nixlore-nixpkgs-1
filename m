From: "aurreland" <aurreland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] material-maker: init at 1.3
Date: Sat, 03 Aug 2024 00:54:46 +0000
Message-ID: <331491.rc1702422615@nixpkgs.nixlore.dev>
In-Reply-To: <331491.rc1702330657@nixpkgs.nixlore.dev>
References: <331491@nixpkgs.nixlore.dev> <331491.rc1702330657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331491#discussion_r1702422615
X-GitHub-Login: aurreland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/material-maker/package.nix b/pkgs/by-name/ma/material-maker/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +    ''
> +    + lib.optionalString stdenv.isDarwin ''
> +      mkdir -p $out/Applications
> +      cp -r ./material_maker.app $out/Applications
> +    ''
> +    + ''
> +      runHook postInstall
> +    '';

Seems definitely better than using lib exec for sure though shouldn't it all be in the lib optional isLinux bc for Darwin everything is put in the .app/ correct me if I am wrong. Maybe see  the aur for inspiration https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=material-maker-bin
