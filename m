From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtiff: Add LERC support
Date: Fri, 22 Mar 2024 15:44:22 +0000
Message-ID: <290556.r1955152282@nixpkgs.nixlore.dev>
In-Reply-To: <290556@nixpkgs.nixlore.dev>
References: <290556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290556#pullrequestreview-1955152282
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I re-tested current state of this PR (with `lerc` added to `buildInputs`) and I confirm that it works for adding LERC support for GDAL

```
nix-build -A gdal

./result/bin/gdal_create -outsize 10 10 -co COMPRESS=LERC_DEFLATE test.tif

./result/bin/gdalinfo test.tif | grep LERC
  COMPRESSION=LERC_DEFLATE
  LERC_VERSION=2.4
```

I think this PR is good to be merged and is a low risk to all `libtiff` reverse dependencies.

Reviewed-by: imincik <imincik@users.noreply.github.com>
