From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] exfetch: init at 1.3.5
Date: Wed, 08 Jul 2026 19:58:25 +0000
Message-ID: <420636.rc3546887067@nixpkgs.nixlore.dev>
In-Reply-To: <420636.patch.2c110d752014@nixpkgs.nixlore.dev>
References: <420636@nixpkgs.nixlore.dev> <420636.patch.2c110d752014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420636#discussion_r3546887067
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/exfetch/package.nix b/pkgs/by-name/ex/exfetch/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    owner = "Izder456";
> +    repo = "exfetch";
> +    tag = version;
> +    hash = "sha256-Dw6NQBcPNpmLWClJ3uPBPPOF5WBMULAn2vEIl4ewkec=";
> +    fetchSubmodules = true;
> +  };
> +
> +  buildPhase = "make";

`make` run is already covered by `format = "make";`
https://github.com/NixOS/nixpkgs/blob/c6e1d1e0eebf3a5338abc4bde24e4e88d58a6f01/pkgs/development/compilers/crystal/build-package.nix#L142
which is also a default
https://github.com/NixOS/nixpkgs/blob/c6e1d1e0eebf3a5338abc4bde24e4e88d58a6f01/pkgs/development/compilers/crystal/build-package.nix#L24
but since there's no `build` target in the [Makefile](https://codeberg.org/Izder456/exfetch/src/tag/1.7/Makefile), let's use the `all` target:
```suggestion
  buildTargets = [ "all" ];
```
