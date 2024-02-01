From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsc: init at 1.3
Date: Thu, 01 Feb 2024 23:09:22 +0000
Message-ID: <283431.rc1475287619@nixpkgs.nixlore.dev>
In-Reply-To: <283431.patch.a64183fc085d@nixpkgs.nixlore.dev>
References: <283431@nixpkgs.nixlore.dev> <283431.patch.a64183fc085d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283431#discussion_r1475287619
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gs/gsc/package.nix b/pkgs/by-name/gs/gsc/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  cmakeFlags = [ "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}" ];
> +
> +  meta = with lib; {
> +    homepage = "https://heasarc.gsfc.nasa.gov/w3browse/all/gsc.html";
> +    description = "Hubble Guide Stars Catalog";
> +    platforms = platforms.all;
> +    license = licenses.cc-by-sa-40;

```suggestion
    license = unfree;
```
According to https://gsss.stsci.edu/Acknowledgements/DataCopyrights.htm
> The GSC-I is copyright (c) 1989-1996 by the Association of Universities for Research in Astronomy, Inc. All Rights Reserved. [[contact](mailto:mclean@stsci.edu?subject=GSC1%20copyright)]

I think that makes this `unfree`, sadly.
