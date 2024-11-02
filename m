From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ndcurves: init at 1.4.1
Date: Sat, 02 Nov 2024 17:26:10 +0000
Message-ID: <347703.rc1826605682@nixpkgs.nixlore.dev>
In-Reply-To: <347703.rc1822455009@nixpkgs.nixlore.dev>
References: <347703@nixpkgs.nixlore.dev> <347703.rc1822455009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347703#discussion_r1826605682
X-GitHub-Login: nim65s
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

thanks, do you know which ones ? Or should I just avoid all tests on those platforms ?
