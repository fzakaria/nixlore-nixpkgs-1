From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ndcurves: init at 1.4.1
Date: Sat, 02 Nov 2024 17:30:43 +0000
Message-ID: <347703.rc1826606296@nixpkgs.nixlore.dev>
In-Reply-To: <347703.rc1822455009@nixpkgs.nixlore.dev>
References: <347703@nixpkgs.nixlore.dev> <347703.rc1822455009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347703#discussion_r1826606296
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nd/ndcurves/package.nix b/pkgs/by-name/nd/ndcurves/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +      (lib.cmakeBool "BUILD_PYTHON_INTERFACE" pythonSupport)
> +      (lib.cmakeBool "CURVES_WITH_PINOCCHIO_SUPPORT" true)
> +    ]
> +    ++ lib.optional stdenv.hostPlatform.isDarwin (
> +      lib.cmakeFeature "CMAKE_CTEST_ARGUMENTS" "--exclude-regex;'curves_tests|python-curves'"
> +    );
> +
> +  doCheck = true;

On x86_64-darwin: 8 - test-so3-smooth (Failed)
On aarch64-linux: 1 - curves_tests (Failed)

This is from the ofborg output. You can find it in the "Checks" tab.
