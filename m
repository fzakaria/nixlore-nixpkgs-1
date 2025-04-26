From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] linien-gui: fix build
Date: Sat, 26 Apr 2025 18:02:27 +0000
Message-ID: <400799.rc2061521926@nixpkgs.nixlore.dev>
In-Reply-To: <400799.rc2061394504@nixpkgs.nixlore.dev>
References: <400799@nixpkgs.nixlore.dev> <400799.rc2061394504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400799#discussion_r2061521926
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -91,6 +91,21 @@ buildPythonPackage {
> [...]
> +  #
> +  # https://discourse.nixos.org/t/several-comments-about-priorities-and-new-policies-in-the-python-ecosystem/51790
> +  #
> +  # Being able to build (& run) with Numpy 1 helps for python environments
> +  # that override globally the `numpy` attribute to point to `numpy_1`.
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "numpy>2.0.0,<2.5" numpy

> #402053
>
> I am beginning to wonder where "numpy>2.0.0,<2.5" came from in the first place ...

From pandas :facepalm:
