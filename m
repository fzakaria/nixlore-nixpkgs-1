From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gz-math: init at 9.1.0
Date: Wed, 29 Apr 2026 15:06:47 +0000
Message-ID: <401753.rc3162035271@nixpkgs.nixlore.dev>
In-Reply-To: <401753.rc3109970482@nixpkgs.nixlore.dev>
References: <401753@nixpkgs.nixlore.dev> <401753.rc3109970482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401753#discussion_r3162035271
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-math/package.nix b/pkgs/by-name/gz/gz-math/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +      "add_subdirectory(gtest_vendor)" "# add_subdirectory(gtest_vendor)"
> +
> +    # Fix missing iomanip includes more carefully
> +    for file in src/*_TEST.cc; do
> +      if grep -q "std::setprecision" "$file" && ! grep -q "#include <iomanip>" "$file"; then
> +        sed -i '1i#include <iomanip>' "$file"
> +      fi
> +    done

i've removed it.
