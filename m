From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xtensor-blas: init at 0.21.0
Date: Fri, 20 Jun 2025 21:36:47 +0000
Message-ID: <417857.rc2159690198@nixpkgs.nixlore.dev>
In-Reply-To: <417857.patch.bed3f503627c@nixpkgs.nixlore.dev>
References: <417857@nixpkgs.nixlore.dev> <417857.patch.bed3f503627c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417857#discussion_r2159690198
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xt/xtensor-blas/package.nix b/pkgs/by-name/xt/xtensor-blas/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +      --replace-fail 'TEST(xlapack,' 'TEST(DISABLED_xlapack,'
> +    substituteInPlace test/test_linalg.cpp \
> +      --replace-fail 'TEST(xlinalg,' 'TEST(DISABLED_xlinalg,'
> +    substituteInPlace test/test_lstsq.cpp \
> +      --replace-fail 'TEST(xtest_extended,' 'TEST(DISABLED_xtest_extended,'
> +    substituteInPlace test/test_qr.cpp \
> +      --replace-fail 'TEST(xtest_extended,' 'TEST(DISABLED_xtest_extended,'
> +  '';

Commonly individual gtest cases can be disabled with the `GTEST_FILTER` environment variable. There are plenty of examples in nixpkgs. For example, here:

https://github.com/NixOS/nixpkgs/blob/c369e999cda11ab21c0672855f93667fdb35cb8d/pkgs/by-name/wa/wangle/package.nix#L76-L89

Could you check if this works in this case?
