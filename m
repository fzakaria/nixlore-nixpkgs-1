From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitbox: init at 4.46.3
Date: Sun, 31 Dec 2023 18:56:09 +0000
Message-ID: <267064.rc1438919020@nixpkgs.nixlore.dev>
In-Reply-To: <267064.r1799684222@nixpkgs.nixlore.dev>
References: <267064@nixpkgs.nixlore.dev> <267064.r1799684222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267064#discussion_r1438919020
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bitbox/default.nix b/pkgs/applications/blockchains/bitbox/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  web = buildNpmPackage {
> +    pname = "bitbox-web";
> +    inherit version;
> +    inherit src;
> +    sourceRoot = "source/frontends/web";
> +    npmDepsHash = "sha256-bnMmeSX8UZpndHK0NMLQhX1GSunO0JSyZdUTfG+rSpY=";
> +    installPhase = "cp -r build $out";
> +  };

```suggestion
  version = "4.40.0";

  src = fetchFromGitHub {
    owner = "digitalbitbox";
    repo = "bitbox-wallet-app";
    rev = "v${version}";
    fetchSubmodules = true;
    hash = "sha256-kvkfz9zwleZNB+leefx+cciJCPkFSSRDxBNRKNqeODc=";
  };

  web = buildNpmPackage {
    pname = "bitbox-web";
    inherit version src;
    sourceRoot = "source/frontends/web";
    npmDepsHash = "sha256-bnMmeSX8UZpndHK0NMLQhX1GSunO0JSyZdUTfG+rSpY=";
    installPhase = "cp -r build $out";
  };
```
small formatting thing making it easier to read.
