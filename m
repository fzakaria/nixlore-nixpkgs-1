From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gz-math: init at 9.1.0
Date: Tue, 27 May 2025 11:22:08 +0000
Message-ID: <401753.rc2108924948@nixpkgs.nixlore.dev>
In-Reply-To: <401753.patch.5c150cdfc914@nixpkgs.nixlore.dev>
References: <401753@nixpkgs.nixlore.dev> <401753.patch.5c150cdfc914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401753#discussion_r2108924948
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-math/package.nix b/pkgs/by-name/gz/gz-math/package.nix
> @@ -0,0 +1,153 @@
> [...]
> +          # Also comment out any multi-line find_package calls
> +          sed -i '/^find_package(Python3/,/)/c\
> +      # find_package(Python3 COMPONENTS Interpreter) - disabled' CMakeLists.txt
> +
> +          # Also patch src/CMakeLists.txt if it has Python-related content
> +          if [ -f src/CMakeLists.txt ]; then
> +            substituteInPlace src/CMakeLists.txt \
> +              --replace-fail "add_subdirectory(python_pybind11)" "# add_subdirectory(python_pybind11)"

Not sure how to feel about optional src patching, I'll let @nim65s decide this one
