From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.vispy: unbreak
Date: Mon, 08 Jul 2024 22:11:36 +0000
Message-ID: <325366.rc1669388746@nixpkgs.nixlore.dev>
In-Reply-To: <325366.patch.a7ea742bef25@nixpkgs.nixlore.dev>
References: <325366@nixpkgs.nixlore.dev> <325366.patch.a7ea742bef25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325366#discussion_r1669388746
X-GitHub-Login: kirillrdy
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

should we also change `numpy` to `numpy_2`  ( in probagatedBuildInputs )  ? or is it going to cause more issues ?
