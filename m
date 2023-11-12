From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: Suppress spammy warnings
Date: Sun, 12 Nov 2023 08:58:29 +0000
Message-ID: <266995.rc1390365768@nixpkgs.nixlore.dev>
In-Reply-To: <266995.patch.c8f136c23683@nixpkgs.nixlore.dev>
References: <266995@nixpkgs.nixlore.dev> <266995.patch.c8f136c23683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266995#discussion_r1390365768
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -150,6 +150,8 @@ in buildPythonPackage rec {
>      # Propagate CUPTI to Kineto by overriding the search path with environment variables.
>      # https://github.com/pytorch/pytorch/pull/108847
>      ./pytorch-pr-108847.patch
> +  ] ++ lib.optionals rocmSupport [
> +    ./0000-rocm-suppress-spammy-warnings.patch

The build system can be bypassed with

`NIX_CFLAGS_COMPILE`

ex: https://github.com/NixOS/nixpkgs/blob/bab997db72a94fd58c6d3864f71ad8a81544cc6a/pkgs/development/libraries/libdynd/default.nix#L18

There are a lot of warnings even without `rocmSupport` so it would be good to reduce those too.
