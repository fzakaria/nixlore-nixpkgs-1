From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libtensorflow: 2.13.0 -> 2.14.0
Date: Sun, 10 Nov 2024 20:14:15 +0000
Message-ID: <272838.rc1835773225@nixpkgs.nixlore.dev>
In-Reply-To: <272838.rc1832628249@nixpkgs.nixlore.dev>
References: <272838@nixpkgs.nixlore.dev> <272838.rc1832628249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272838#discussion_r1835773225
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -64,14 +75,15 @@
> [...]
>    # that in nix as well. It would make some things easier and less confusing, but
>    # it would also make the default tensorflow package unfree. See
>    # https://groups.google.com/a/tensorflow.org/forum/#!topic/developers/iRCt5m4qUz0
>    config,
>    cudaSupport ? config.cudaSupport,
>    cudaPackages,
> -  cudaCapabilities ? cudaPackages.cudaFlags.cudaCapabilities,
> +  cudaCapabilities ? lib.optionals (config.cudaSupport) cudaPackages.cudaFlags.cudaCapabilities,

> also curious why this change is necessary

Turns out it isn't. AFAIR, introducing a conditional was necessary to compile for non-CUDA on one of the earlier rebases during the work on this PR, when access to the CUDA packages worked differently (`cudaPackagesGoogle` etc.).
