From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradioPackages.bladeRF: init at 0-unstable-2023-11-20
Date: Sat, 09 Nov 2024 20:37:08 +0000
Message-ID: <345249.rc1835520197@nixpkgs.nixlore.dev>
In-Reply-To: <345249.patch.27d0dee29843@nixpkgs.nixlore.dev>
References: <345249@nixpkgs.nixlore.dev> <345249.patch.27d0dee29843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345249#discussion_r1835520197
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/gnuradio-modules/bladeRF/default.nix b/pkgs/development/gnuradio-modules/bladeRF/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +      spdlog
> +    ]
> +    ++ lib.optionals (gnuradio.hasFeature "python-support") [
> +      python.pkgs.numpy
> +      python.pkgs.pybind11
> +    ];
> +  cmakeFlags = [
> +    (if (gnuradio.hasFeature "python-support") then "-DENABLE_PYTHON=ON" else "-DENABLE_PYTHON=OFF")

```suggestion
    (lib.cmakeBool "ENABLE_PYTHON" (gnuradio.hasFeature "python-support"))
```
Should also work
