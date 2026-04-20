From: "taylorhoward92" <taylorhoward92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gz-math: init at 9.1.0
Date: Mon, 20 Apr 2026 10:29:41 +0000
Message-ID: <401753.rc3109970482@nixpkgs.nixlore.dev>
In-Reply-To: <401753.patch.5c150cdfc914@nixpkgs.nixlore.dev>
References: <401753@nixpkgs.nixlore.dev> <401753.patch.5c150cdfc914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401753#discussion_r3109970482
X-GitHub-Login: taylorhoward92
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

Have you proposed this fix upstream?
