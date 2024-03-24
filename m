From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages_6.hiprand: init at 6.0.2
Date: Sun, 24 Mar 2024 00:21:45 +0000
Message-ID: <298451.rc1536712718@nixpkgs.nixlore.dev>
In-Reply-To: <298451.patch.f528df9f3763@nixpkgs.nixlore.dev>
References: <298451@nixpkgs.nixlore.dev> <298451.patch.f528df9f3763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298451#discussion_r1536712718
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/hiprand/default.nix b/pkgs/development/rocm-modules/6/hiprand/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +, rocmUpdateScript
> +, cmake
> +, rocm-cmake
> +, clr
> +, rocrand
> +, gtest
> +, gbenchmark
> +, buildTests ? false

When this is set to true the build fails.

```
.2.drv^*'
-- Installing: /nix/store/wj6ad2h1mdq97vq51qxv5ps36l4imv6y-hiprand-6.0.2/bin/test_hiprand_cpp_wrapper
-- Set non-toolchain portion of runtime path of "/nix/store/wj6ad2h1mdq97vq51qxv5ps36l4imv6y-hiprand-6.0.2/bin/test_hiprand_cpp_wrapper" to ""
-- Installing: /nix/store/wj6ad2h1mdq97vq51qxv5ps36l4imv6y-hiprand-6.0.2/bin/test_hiprand_kernel
-- Set non-toolchain portion of runtime path of "/nix/store/wj6ad2h1mdq97vq51qxv5ps36l4imv6y-hiprand-6.0.2/bin/test_hiprand_kernel" to ""
-- Installing: /nix/store/wj6ad2h1mdq97vq51qxv5ps36l4imv6y-hiprand-6.0.2/bin/test_hiprand_linkage
-- Set non-toolchain portion of runtime path of "/nix/store/wj6ad2h1mdq97vq51qxv5ps36l4imv6y-hiprand-6.0.2/bin/test_hiprand_linkage" to ""
-- Installing: /nix/store/wj6ad2h1mdq97vq51qxv5ps36l4imv6y-hiprand-6.0.2/bin/hipRAND/CTestTestfile.cmake
-- Installing: /nix/store/wj6ad2h1mdq97vq51qxv5ps36l4imv6y-hiprand-6.0.2/share/doc/hiprand/LICENSE.txt
rmdir: failed to remove '/nix/store/wj6ad2h1mdq97vq51qxv5ps36l4imv6y-hiprand-6.0.2/bin': Directory not empty
/nix/store/hylcibqj87y8flsj51d2dpc7fiy6g1gx-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
```
