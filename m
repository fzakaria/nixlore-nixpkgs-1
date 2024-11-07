From: "adfaure" <adfaure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Kindle Comic Converter (kcc) : 5.5.1 -> 7.3.3
Date: Thu, 07 Nov 2024 21:45:14 +0000
Message-ID: <323382.rc1833410496@nixpkgs.nixlore.dev>
In-Reply-To: <323382.rc1832850781@nixpkgs.nixlore.dev>
References: <323382@nixpkgs.nixlore.dev> <323382.rc1832850781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323382#discussion_r1833410496
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mozjpeg_lossless_optimization/default.nix b/pkgs/development/python-modules/mozjpeg_lossless_optimization/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  # This package needs cmake, but it is not the default builder
> +  dontUseCmakeConfigure = true;
> +
> +  buildInputs = [ mozjpeg ];
> +  nativeBuildInputs = [ cmake ];
> +  propagatedBuildInputs = [ python3Packages.cffi ];
> +

Thank you! Activating the tests was the right approach.

- To resolve the issue, I removed the directory that shared the module's name. It appears to be a known problem: https://github.com/NixOS/nixpkgs/issues/255262.
 - I switched fetchPyPi to fetchFromGithub because the PyPI archive lacks a required file (image.jpg) needed for the tests.
