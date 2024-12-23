From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiledb: fix libcxx builds
Date: Mon, 23 Dec 2024 20:33:34 +0000
Message-ID: <367289.c2560265858@nixpkgs.nixlore.dev>
In-Reply-To: <367289@nixpkgs.nixlore.dev>
References: <367289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367289#issuecomment-2560265858
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Though for me `gdal` failed with
> 
> ```
> FAILED gcore/vsicurl_streaming.py::test_vsicurl_streaming_real_resource - Failed
> ```

flaky tests? I had wcs.py::test_wcs_6 fail then passed when I built again on x64 darwin. gdal seems like it built on hydra 
https://hydra.nixos.org/job/nixpkgs/trunk/gdal.x86_64-darwin
and is available via cache on aarch64 darwin but isn't listed on hydra for some reason.
```
copying path '/nix/store/az1svk4h3qs3mc21x8g7ai355hjd3166-gdal-3.10.0' from 'https://cache.nixos.org'...
```
