From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdal: 2.5.6 -> 2.6.1
Date: Sun, 03 Dec 2023 20:51:20 +0000
Message-ID: <271463.c1837596360@nixpkgs.nixlore.dev>
In-Reply-To: <271463@nixpkgs.nixlore.dev>
References: <271463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271463#issuecomment-1837596360
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GRASS fails to build with this version of PDAL with this error:

```
       > checking whether to use PDAL... yes
       > configure: error: *** Unable to locate suitable (>=1.7.1) PDAL library.
       For full logs, run 'nix log /nix/store/34pn0x7zxwrbjk0i658wds5cxwrybm6h-grass-8.3.1.drv'.
```

which is strange, because PDAL is correctly found

```
pkg-config --libs pdal
-L/nix/store/si3p75gi85bba12zqlpwf3aggqis0255-gdal-3.8.1/lib -L/nix/store/8iqf3yxqy256rsr7zqb1w0i503qxws12-libxml2-2.11.5/lib -L/nix/store/h2yjcv9pfrzyw8j59fvyi69svcwgd83l-pdal-2.6.1//nix/store/h2yjcv9pfrzyw8j59fvyi69svcwgd83l-pdal-2.6.1/lib -lpdalcpp -lgdal -lxml2

pkg-config --cflags pdal
-I/nix/store/si3p75gi85bba12zqlpwf3aggqis0255-gdal-3.8.1/include -I/nix/store/qr95q8fnpn7jfmh8bv5q560vxy332s2z-libxml2-2.11.5-dev/include/libxml2 -I/nix/store/h2yjcv9pfrzyw8j59fvyi69svcwgd83l-pdal-2.6.1/include/pdal
```
