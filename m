From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gz-math: init at 9.1.0
Date: Sun, 06 Jul 2025 19:28:03 +0000
Message-ID: <401753.rc2188525539@nixpkgs.nixlore.dev>
In-Reply-To: <401753.rc2108919839@nixpkgs.nixlore.dev>
References: <401753@nixpkgs.nixlore.dev> <401753.rc2108919839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401753#discussion_r2188525539
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-math/package.nix b/pkgs/by-name/gz/gz-math/package.nix
> @@ -0,0 +1,153 @@
> [...]
> +  # Configure CMake flags based on Python support
> +  cmakeFlags =
> +    [
> +      "-DSKIP_SWIG=${if enablePython then "OFF" else "ON"}"
> +    ]
> +    ++ lib.optionals enablePython [
> +      "-DPYTHON_EXECUTABLE=${python3Packages.python}/bin/python"
> +      "-DPython3_EXECUTABLE=${python3Packages.python}/bin/python"

Sorry, I was mislead by your message:
> Since there is obviously no longer any interest in solving the problem and the package build works fine as it is, I consider the matter closed.

The matter is closed because those lines are no longer here (I missed that fact), not because reviewers lost any interest in problem solving
