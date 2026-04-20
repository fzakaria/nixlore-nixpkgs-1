From: "taylorhoward92" <taylorhoward92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gz-math: init at 9.1.0
Date: Mon, 20 Apr 2026 10:29:42 +0000
Message-ID: <401753.rc3109970495@nixpkgs.nixlore.dev>
In-Reply-To: <401753.patch.5c150cdfc914@nixpkgs.nixlore.dev>
References: <401753@nixpkgs.nixlore.dev> <401753.patch.5c150cdfc914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401753#discussion_r3109970495
X-GitHub-Login: taylorhoward92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-math/package.nix b/pkgs/by-name/gz/gz-math/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +    # Pass the derivation path. Nix's CMAKE_PREFIX_PATH setup should handle the rest.
> +    "-DCMAKE_PREFIX_PATH=${gz-cmake}"
> +
> +    (lib.cmakeBool "SKIP_SWIG" (!withPython))
> +    (lib.cmakeBool "SKIP_PYBIND11" (!withPython))
> +  ];
> +
> +  doCheck = true;

You will probably find you need to disable some tests once you enable darwin:
```
disabledTests = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
    # Non-deterministic random tests fail on aarch64-darwin
    "GaussMarkovProcess_TEST.rb"
    "Rand_TEST.rb"
  ];
```
