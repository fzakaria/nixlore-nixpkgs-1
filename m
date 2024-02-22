From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: Split tests into separate attributes
Date: Thu, 22 Feb 2024 01:36:37 +0000
Message-ID: <290298.rc1498509392@nixpkgs.nixlore.dev>
In-Reply-To: <290298.patch.de01ad8151b3@nixpkgs.nixlore.dev>
References: <290298@nixpkgs.nixlore.dev> <290298.patch.de01ad8151b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290298#discussion_r1498509392
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdal/tests.nix b/pkgs/development/libraries/gdal/tests.nix
> @@ -1,34 +1,40 @@
> [...]
> +  ogrinfo-version = testers.testVersion {
> +    package = gdal;
> +    command = "${lib.getExe' gdal "ogrinfo"} --version";
> +  };
> +
> +  gdalinfo-version = testers.testVersion {
> +    package = gdal;
> +    command = "${lib.getExe' gdal "gdalinfo"} --version";

```suggestion
    command = "gdalinfo --version";
```
