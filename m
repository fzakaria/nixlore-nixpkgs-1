From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] idris2Packages.idris2Lsp: init at 2024-01-21
Date: Thu, 25 Jan 2024 17:42:18 +0000
Message-ID: <283648.rc1466725044@nixpkgs.nixlore.dev>
In-Reply-To: <283648.rc1466643669@nixpkgs.nixlore.dev>
References: <283648@nixpkgs.nixlore.dev> <283648.rc1466643669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283648#discussion_r1466725044
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/idris2/build-idris.nix b/pkgs/development/compilers/idris2/build-idris.nix
> @@ -12,62 +12,75 @@
> [...]
> +      scheme_app="$(find ./build/exec -name '*_app')"
> +      if [ "$scheme_app" = ''' ]; then
> +        mv -- build/exec/* $out/bin/
> +        chmod +x $out/bin/*
> +        # ^ remove after Idris2 0.8.0 is released. will be superfluous:
> +        # https://github.com/idris-lang/Idris2/pull/3189
> +      else
> +        cd build/exec/*_app

Correct; we just don’t know the name here is all.
