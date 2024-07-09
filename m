From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.vispy: unbreak
Date: Tue, 09 Jul 2024 21:42:12 +0000
Message-ID: <325366.rc1671274018@nixpkgs.nixlore.dev>
In-Reply-To: <325366.rc1669388746@nixpkgs.nixlore.dev>
References: <325366@nixpkgs.nixlore.dev> <325366.rc1669388746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325366#discussion_r1671274018
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vispy/default.nix b/pkgs/development/python-modules/vispy/default.nix
> @@ -31,6 +31,13 @@ buildPythonPackage rec {
>      hash = "sha256-77u4R6kIuvfnFpq5vylhOKOTZPNn5ssKjsA61xaZ0x0=";
>    };
>  
> +  postPatch = ''
> +    # https://numpy.org/devdocs/dev/depending_on_numpy.html#numpy-2-0-specific-advice
> +    # upstream enforce builds with numpy 2+, which is backward compat with 1.xx
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "numpy>=2.0.0rc2" "numpy"

I imagine that will make it difficult to combine into a python env with other packages that rely on `numpy`. I tested it with `numpy_2` and it works, so i'll wait until the `nompy` attribute switches to v2 in nixpkgs.
