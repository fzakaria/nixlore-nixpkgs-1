From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openmpi: fix wrapperData on darwin platform
Date: Sun, 16 Mar 2025 07:37:46 +0000
Message-ID: <389036.c2727244074@nixpkgs.nixlore.dev>
In-Reply-To: <389036@nixpkgs.nixlore.dev>
References: <389036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389036#issuecomment-2727244074
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From some unclear reason the last nixpkgs-review attempt failed for me completely now, so I decided to focus only on `mapclassify`. This is the dependence relation to openmpi:

```
/nix/store/q534afl0qwi6n7q06b685fnf3y44qsg5-python3.12-mapclassify-2.8.1.drv
└───/nix/store/dj6r9xrkpfy7v6z69h6vbyvafm7r6d2c-python3.12-geopandas-1.0.1.drv
    └───/nix/store/20ms4jwvb6d1s3p8j2mq2953gf1np0h6-python3.12-pyogrio-0.10.0.drv
        └───/nix/store/gg9ss11wb2m7i617rjbs2xspzi601492-gdal-3.10.2.drv
            └───/nix/store/chydi4gh9b8wy66p7h0pf0l4fmpm6yyq-netcdf-4.9.3.drv
                └───/nix/store/21axyf9imshcgs2avcwgl84ka7hi6llq-openmpi-5.0.6.drv

```

And this is the full log:

https://gist.github.com/doronbehar/b2566cb13250c6229d64e4b582f7e999

It fails for me very consistently, in the same way for `python312Packages.mapclassify` too. I'm ccing the @NixOS/geospatial team because I think you'd be interested in this phenomena - a change in openmpi causes the test suite of mapclassify to segfault! The error doesn't occur on `x86_64-linux` .
