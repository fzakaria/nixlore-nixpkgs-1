From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rasterio: 1.3.9 -> 1.3.10
Date: Thu, 18 Apr 2024 11:25:50 +0000
Message-ID: <304358.c2063638225@nixpkgs.nixlore.dev>
In-Reply-To: <304358@nixpkgs.nixlore.dev>
References: <304358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304358#issuecomment-2063638225
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sikmir ,

1. This fails:
```
~/.cache/nixpkgs-review/pr-304358-7]$ ./results/python311Packages.rasterio/bin/rio --version
```

2. BUT this works:

```
~/.cache/nixpkgs-review/pr-304358-7/results/python311Packages.rasterio/bin/rio --version
```

The reason why command in executed in `nixpkgs-review` shell fails is because this shell contains both `python311Packages` and `python312Packages` packages exported on `PATH`. You can see mixture of `python3.11-rasterio-1.3.10` and `python3.12-rasterio-1.3.10` in your error message.

In summary, `rasterio` package is built and works correctly and the error we see is only due to conflicting installation of multiple versions in `nixpkgs-reivew` shell.
