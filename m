From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cups-idprt-{tspl, barcode, mt888, mt890, sp900}: init
Date: Wed, 05 Jun 2024 11:53:19 +0000
Message-ID: <308317.rc1627608735@nixpkgs.nixlore.dev>
In-Reply-To: <308317@nixpkgs.nixlore.dev>
References: <308317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308317#discussion_r1627608735
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-idprt/package.nix b/pkgs/by-name/cu/cups-idprt/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  ];
> +
> +  patchPhase = ''
> +    runHook prePatch
> +    sed -i 's/cupsModelNumber: 37155/cupsModelNumber: 20/g' ppd/*
> +    sed -i 's/cupsFilter: "application\/vnd.cups-raster 100 raster-tspl"/cupsFilter: "application\/vnd.cups-raster 0 rastertolabel"/g' ppd/*
> +    runHook postPatch
> +  '';

```suggestion
  postPatch = ''
    sed -i ppd/* \
      -e 's/cupsModelNumber: 37155/cupsModelNumber: 20/g' \
      -e 's/cupsFilter: "application\/vnd.cups-raster 100 raster-tspl"/cupsFilter: "application\/vnd.cups-raster 0 rastertolabel"/g'
  '';
```
