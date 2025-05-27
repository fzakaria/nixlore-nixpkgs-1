From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gz-math: init at 9.1.0
Date: Tue, 27 May 2025 14:59:22 +0000
Message-ID: <401753.rc2109440184@nixpkgs.nixlore.dev>
In-Reply-To: <401753.rc2108922008@nixpkgs.nixlore.dev>
References: <401753@nixpkgs.nixlore.dev> <401753.rc2108922008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401753#discussion_r2109440184
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-math/package.nix b/pkgs/by-name/gz/gz-math/package.nix
> @@ -0,0 +1,153 @@
> [...]
> +      rm -r test/gtest_vendor
> +      substituteInPlace test/CMakeLists.txt --replace-fail \
> +          "add_subdirectory(gtest_vendor)" "# add_subdirectory(gtest_vendor)"
> +
> +      # Fix missing iomanip header in test files that use std::setprecision
> +      for file in src/*_TEST.cc; do
> +        if grep -q "setprecision" "$file"; then
> +          sed -i '1i#include <iomanip>' "$file"

I don't know `substituteInPlace`. Replacing `sed` with `substituteInPlace` produces the following:
```sh

error: builder for '/nix/store/f88abk4256xwcpwbz6y1d3qfxnl1lzn3-gz-math-8.2.0.drv' failed with exit code 1;
       last 5 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/9rqs4sjbx6197d0biad5yfxdwy3y2m2k-source
       > source root is source
       > Running phase: patchPhase
       > substitute(): ERROR: file '-i' does not exist
       For full logs, run:
         nix log /nix/store/f88abk4256xwcpwbz6y1d3qfxnl1lzn3-gz-math-8.2.0.drv
```
