From: "taylorhoward92" <taylorhoward92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gz-math: init at 9.1.0
Date: Mon, 20 Apr 2026 10:29:41 +0000
Message-ID: <401753.rc3109970473@nixpkgs.nixlore.dev>
In-Reply-To: <401753.patch.5c150cdfc914@nixpkgs.nixlore.dev>
References: <401753@nixpkgs.nixlore.dev> <401753.patch.5c150cdfc914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401753#discussion_r3109970473
X-GitHub-Login: taylorhoward92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-math/package.nix b/pkgs/by-name/gz/gz-math/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +  ++ lib.optionals withPython [
> +    python3Packages.python
> +    python3Packages.pybind11
> +  ];
> +
> +  cmakeFlags = [
> +    # Pass the derivation path. Nix's CMAKE_PREFIX_PATH setup should handle the rest.
> +    "-DCMAKE_PREFIX_PATH=${gz-cmake}"

`-DCMAKE_PREFIX_PATH=${gz-cmake}` can cause issues here. nixpkgs cmake setup hook already populates `CMAKE_PREFIX_PATH` from `buildInputs` and `nativeBuildInputs`. Explicitly setting it here replaces that auto-populated value with just `gz-cmake` so it masks other transitive deps.

I found this issue when `gz-physics` consumed `gz-math` alongside `dartsim`/`bullet` and the overridden prefix path hid transitive deps and caused  "package not found" errors in that build. Removing this line fixed that issue.
