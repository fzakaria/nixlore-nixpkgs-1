From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pinocchio: Disable test that fails on darwin
Date: Sun, 24 Nov 2024 14:38:50 +0000
Message-ID: <358668.rc1855465279@nixpkgs.nixlore.dev>
In-Reply-To: <358668.patch.0fd499992dcc@nixpkgs.nixlore.dev>
References: <358668@nixpkgs.nixlore.dev> <358668.patch.0fd499992dcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358668#discussion_r1855465279
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pinocchio/package.nix b/pkgs/by-name/pi/pinocchio/package.nix
> @@ -88,13 +88,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      (lib.cmakeBool "BUILD_WITH_COLLISION_SUPPORT" collisionSupport)
> +      (lib.cmakeBool "INSTALL_DOCUMENTATION" true)
> +      # Disable test that fails on darwin
> +      # https://github.com/stack-of-tasks/pinocchio/blob/42306ed023b301aafef91e2e76cb070c5e9c3f7d/flake.nix#L24C1-L27C17
> +    ]
> +    ++ (lib.optionals stdenv.hostPlatform.isDarwin [
> +      (lib.cmakeFeature "CMAKE_CTEST_ARGUMENTS" "--exclude-regex;pinocchio-example-py-casadi-quadrotor-ocp")
> +    ]);

```suggestion
    ++ lib.optionals stdenv.hostPlatform.isDarwin [
      (lib.cmakeFeature "CMAKE_CTEST_ARGUMENTS" "--exclude-regex;pinocchio-example-py-casadi-quadrotor-ocp")
    ];
```
