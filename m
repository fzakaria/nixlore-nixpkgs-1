From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: modernize Python package pytest flags and move away from `pytestFlagsArray`
Date: Sun, 13 Jul 2025 12:01:36 +0000
Message-ID: <424782.rc2203366917@nixpkgs.nixlore.dev>
In-Reply-To: <424782.patch.624897829bf5@nixpkgs.nixlore.dev>
References: <424782@nixpkgs.nixlore.dev> <424782.patch.624897829bf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424782#discussion_r2203366917
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-image/default.nix b/pkgs/development/python-modules/scikit-image/default.nix
> @@ -104,37 +104,17 @@ let
> [...]
> -          # See https://github.com/scikit-image/scikit-image/issues/7061 and https://github.com/scikit-image/scikit-image/issues/7104
> -          "skimage/measure/tests/test_fit.py"
> -        ]
> -        ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
> -          # https://github.com/scikit-image/scikit-image/issues/7104
> -          "skimage/measure/tests/test_moments.py"
> -        ]
> -      );

I'm missing the justification for "python3Packages.scikit-images: drop test item deselections". Were they non-functional? Do the tests pass?
