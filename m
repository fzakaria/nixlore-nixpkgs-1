From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xtensor-blas: init at 0.21.0
Date: Fri, 20 Jun 2025 21:44:57 +0000
Message-ID: <417857.rc2159696418@nixpkgs.nixlore.dev>
In-Reply-To: <417857.patch.bed3f503627c@nixpkgs.nixlore.dev>
References: <417857@nixpkgs.nixlore.dev> <417857.patch.bed3f503627c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417857#discussion_r2159696418
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xt/xtensor-blas/package.nix b/pkgs/by-name/xt/xtensor-blas/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +      --replace-fail 'TEST(xlinalg,' 'TEST(DISABLED_xlinalg,'
> +    substituteInPlace test/test_lstsq.cpp \
> +      --replace-fail 'TEST(xtest_extended,' 'TEST(DISABLED_xtest_extended,'
> +    substituteInPlace test/test_qr.cpp \
> +      --replace-fail 'TEST(xtest_extended,' 'TEST(DISABLED_xtest_extended,'
> +  '';
> +  doCheck = true;
> +  checkTarget = "test_xtensor_blas";

IIRC this actually doesn't affect the `ctestCheckHook` at all.
