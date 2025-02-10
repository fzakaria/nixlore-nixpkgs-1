From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xrsh: init at 0.143
Date: Mon, 10 Feb 2025 21:15:31 +0000
Message-ID: <375328.rc1949903293@nixpkgs.nixlore.dev>
In-Reply-To: <375328.patch.75507ec6f8c4@nixpkgs.nixlore.dev>
References: <375328@nixpkgs.nixlore.dev> <375328.patch.75507ec6f8c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375328#discussion_r1949903293
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xrsh/package.nix b/pkgs/by-name/xr/xrsh/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    sha256 = "sha256-0MBBlqL2TWgN94ErI2Joub0Aub5XBxGWXILPDAfiNpc=";
> +  };
> +
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    mkdir $out
> +    cp -r $src/{index.html,src,xrsh.ico,xrsh.svg} $out/.

1. Please don't just dump everything straight into `$out`.
2. The CWD is already within a version of `$src`.

```suggestion
    mkdir -p $out/share/xrsh
    cp -r -t $out/share/xrsh index.html src xrsh.ico xrsh.svg
```
