From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] linien-gui: fix build
Date: Thu, 24 Apr 2025 18:56:47 +0000
Message-ID: <400799.rc2059056783@nixpkgs.nixlore.dev>
In-Reply-To: <400799.patch.e3984ab16d75@nixpkgs.nixlore.dev>
References: <400799@nixpkgs.nixlore.dev> <400799.patch.e3984ab16d75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400799#discussion_r2059056783
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandas/default.nix b/pkgs/development/python-modules/pandas/default.nix
> @@ -84,10 +84,22 @@ let
> [...]
> +    #
> +    # https://discourse.nixos.org/t/several-comments-about-priorities-and-new-policies-in-the-python-ecosystem/51790
> +    #
> +    # Being able to build (& run) with Numpy 1 helps for python environments
> +    # that override globally the `numpy` attribute to point to `numpy_1`.
>      postPatch = ''
>        substituteInPlace pyproject.toml \
> +        --replace-fail "numpy>2.0.0,<2.5" numpy \

Copy/paste error, proposed fix: #401523
