From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xtensor-blas: init at 0.21.0
Date: Thu, 19 Jun 2025 15:26:40 +0000
Message-ID: <417857.rc2157272278@nixpkgs.nixlore.dev>
In-Reply-To: <417857.rc2155044712@nixpkgs.nixlore.dev>
References: <417857@nixpkgs.nixlore.dev> <417857.rc2155044712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417857#discussion_r2157272278
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xt/xtensor-blas/package.nix b/pkgs/by-name/xt/xtensor-blas/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    substituteInPlace test/test_qr.cpp \
> +      --replace 'TEST(xtest_extended,' 'TEST(DISABLED_xtest_extended,'
> +  '';
> +  doCheck = true;
> +  checkTarget = "test_xtensor_blas";
> +  checkPhase = ''
> +    test/$checkTarget
> +  '';

With `ctestCheckHook` I can drop the custom `checkPhase`. I also tried to use `disabledTests` or `ctestFlags` instead of the above `postPatch`, but it seems ctest only sees a single test case ("xtest"), and I was not able to disable individual gtest cases any other way.
