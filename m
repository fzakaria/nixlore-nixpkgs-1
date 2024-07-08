From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sageWithDoc: python 3.12 fixes
Date: Mon, 08 Jul 2024 19:36:01 +0000
Message-ID: <323426.rc1669186262@nixpkgs.nixlore.dev>
In-Reply-To: <323426.patch.ff2707a8dc5e@nixpkgs.nixlore.dev>
References: <323426@nixpkgs.nixlore.dev> <323426.patch.ff2707a8dc5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323426#discussion_r1669186262
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/sagelib.nix b/pkgs/applications/science/math/sage/sagelib.nix
> @@ -171,6 +173,7 @@ buildPythonPackage rec {
>      lrcalc-python
>      matplotlib
>      memory-allocator
> +    meson-python

I think `numpy` should be propagating this because it is required to use `numpy.f2py` (see https://numpy.org/doc/stable/f2py/buildtools/distutils-to-meson.html), but in this case I think it should also make the `ninja` binary accessible. In the meantime, I will add `meson-python` here and `ninja` to Sage's runtime path.

(cc @mweinelt)
