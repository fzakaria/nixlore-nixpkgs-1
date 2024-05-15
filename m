From: "kidanger" <kidanger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtiff: Add ZSTD support
Date: Wed, 15 May 2024 21:11:22 +0000
Message-ID: <311979.c2113463153@nixpkgs.nixlore.dev>
In-Reply-To: <311979@nixpkgs.nixlore.dev>
References: <311979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311979#issuecomment-2113463153
X-GitHub-Login: kidanger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good; would you be OK to add a test to verify this integration?

It seems that libtiff does not have tests for zstd. I'm not sure what would be appropriate for nixpkgs.

The integration is at least validated by gdal. In its tests (adding -vv to the pytest flags), we get:
```
before:
gcore/tiff_read.py::test_tiff_read_zstd SKIPPED (GTiff creation option
ZSTD not supported in this build)                                        [ 49%]

after:
gcore/tiff_read.py::test_tiff_read_zstd PASSED                           [ 49%]
```
