From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bitsandbytes: do not require cuda for non cuda build
Date: Sun, 31 Aug 2025 11:38:33 +0000
Message-ID: <424174.rc2312420567@nixpkgs.nixlore.dev>
In-Reply-To: <424174.patch.313223a967f6@nixpkgs.nixlore.dev>
References: <424174@nixpkgs.nixlore.dev> <424174.patch.313223a967f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424174#discussion_r2312420567
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bitsandbytes/default.nix b/pkgs/development/python-modules/bitsandbytes/default.nix
> @@ -48,73 +46,71 @@ let
> [...]
> -  ];
> +    build-system = [ setuptools ];
>  
> -  preBuild = ''
> -    make -j $NIX_BUILD_CORES
> -    cd .. # leave /build/source/build
> -  '';
> +    buildInputs = [ ];

```suggestion
```
if it is empty, we can just omit it, right?
