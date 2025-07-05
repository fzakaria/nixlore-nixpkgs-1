From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gz-math: init at 9.1.0
Date: Sat, 05 Jul 2025 17:30:17 +0000
Message-ID: <401753.rc2187504610@nixpkgs.nixlore.dev>
In-Reply-To: <401753.rc2108922008@nixpkgs.nixlore.dev>
References: <401753@nixpkgs.nixlore.dev> <401753.rc2108922008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401753#discussion_r2187504610
X-GitHub-Login: nim65s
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

`substituteInPlace` does not have a `-i` flag. You can check how it work in the manual https://nixos.org/manual/nixpkgs/unstable/#fun-substituteInPlace, or in a random use of it in this repo
