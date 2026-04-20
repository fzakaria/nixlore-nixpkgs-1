From: "taylorhoward92" <taylorhoward92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gz-math: init at 9.1.0
Date: Mon, 20 Apr 2026 10:29:42 +0000
Message-ID: <401753.rc3109970484@nixpkgs.nixlore.dev>
In-Reply-To: <401753.patch.5c150cdfc914@nixpkgs.nixlore.dev>
References: <401753@nixpkgs.nixlore.dev> <401753.patch.5c150cdfc914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401753#discussion_r3109970484
X-GitHub-Login: taylorhoward92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-math/package.nix b/pkgs/by-name/gz/gz-math/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +      "add_subdirectory(python_pybind11)" "# add_subdirectory(python_pybind11)"
> +  ''
> +  + lib.optionalString (!withPython) ''
> +    # Properly comment out Python bindings
> +    sed -i '/if (SKIP_PYBIND11)/,/endif()/ {
> +      /if (SKIP_PYBIND11)/ s/^/# /
> +      /else()/,/endif()/ s/^/# /
> +    }' CMakeLists.txt

`gz-math` already honors the native cmake options `SKIP_PYBIND11` and `SKIP_SWIG` so commenting out these blocks via line-range is not necessary.
