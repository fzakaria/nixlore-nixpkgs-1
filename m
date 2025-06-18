From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.warp-lang: init at 1.7.2.post1
Date: Wed, 18 Jun 2025 07:34:41 +0000
Message-ID: <412838.rc2153867688@nixpkgs.nixlore.dev>
In-Reply-To: <412838.rc2153707898@nixpkgs.nixlore.dev>
References: <412838@nixpkgs.nixlore.dev> <412838.rc2153707898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412838#discussion_r2153867688
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/warp-lang/default.nix b/pkgs/development/python-modules/warp-lang/default.nix
> @@ -0,0 +1,248 @@
> [...]
> +      # Broken test on aarch64. Since unittest doesn't support disabling
> +      # a single test, and pytest isn't compatible, we patch the test
> +      # file directly instead.
> +      #
> +      # See: https://github.com/NVIDIA/warp/issues/552
> +      substituteInPlace warp/tests/test_fem.py \
> +        --replace-fail "add_function_test(TestFem, \"test_integrate_gradient\", test_integrate_gradient, devices=devices)" ""
> +    '';

Oh, that's a good reason to keep the comments in the Nix expression, thanks!
