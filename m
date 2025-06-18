From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.warp-lang: init at 1.7.2.post1
Date: Wed, 18 Jun 2025 05:58:17 +0000
Message-ID: <412838.rc2153707898@nixpkgs.nixlore.dev>
In-Reply-To: <412838.patch.fd636882374c@nixpkgs.nixlore.dev>
References: <412838@nixpkgs.nixlore.dev> <412838.patch.fd636882374c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412838#discussion_r2153707898
X-GitHub-Login: GaetanLepage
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

```suggestion
    # Broken test on aarch64. Since unittest doesn't support disabling
    # a single test, and pytest isn't compatible, we patch the test
    # file directly instead.
    #
    # See: https://github.com/NVIDIA/warp/issues/552
    + lib.optionalString stdenv.hostPlatform.isAarch64 ''
      substituteInPlace warp/tests/test_fem.py \
        --replace-fail "add_function_test(TestFem, \"test_integrate_gradient\", test_integrate_gradient, devices=devices)" ""
    '';
```
Nit: it is preferable to keep comments out of Nix strings. It allows them to be changed without causing rebuilds.
