From: "taylorhoward92" <taylorhoward92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gz-math: init at 9.1.0
Date: Mon, 20 Apr 2026 10:29:41 +0000
Message-ID: <401753.rc3109970471@nixpkgs.nixlore.dev>
In-Reply-To: <401753.patch.5c150cdfc914@nixpkgs.nixlore.dev>
References: <401753@nixpkgs.nixlore.dev> <401753.patch.5c150cdfc914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401753#discussion_r3109970471
X-GitHub-Login: taylorhoward92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-math/package.nix b/pkgs/by-name/gz/gz-math/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +    swig
> +  ];
> +
> +  buildInputs = [
> +    gz-utils
> +    eigen
> +    ruby
> +    gtest

- `gtest` should be `checkInputs` only
- `eigen` and `gz-utils` should be `propagatedBuildInputs` as they're exposed through public headers (e.g. `gz/math/eigen3/Conversions.hh` includes `<Eigen/Geometry>`), so every downstream consumer has to re-declare them otherwise. See my [`propagatedBuildInputs`](https://github.com/NixOS/nixpkgs/pull/505237/files#diff-ac37485b1115fe2a3fc1ab196eb803583e3fdb7273183f2dc8b1643d89f6f00aR47-R50)
- `ruby` is only used by tests so can move to `nativeCheckInputs`

When building the full gazebo package set I found that without propagation, I saw a cascade of "Eigen3 not found" errors across `sdformat`, `gz-physics`, `gz-rendering` and `gz-sim` which I tracked back to `gz-math` dep classification
