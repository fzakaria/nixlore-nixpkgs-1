From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: modernize Python package pytest flags and move away from `pytestFlagsArray`
Date: Mon, 14 Jul 2025 17:07:45 +0000
Message-ID: <424782.rc2205410170@nixpkgs.nixlore.dev>
In-Reply-To: <424782.rc2203366917@nixpkgs.nixlore.dev>
References: <424782@nixpkgs.nixlore.dev> <424782.rc2203366917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424782#discussion_r2205410170
X-GitHub-Login: ShamrockLee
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

I didn't notice that the install checks are only enabled in `python3Packages.scikit-image.tests.all-tests` and thought that the successful build of `python3Packages.scikit-image` was due to the deselected items not prefixed with `${installedPackageRoot}`.

Addressed.
