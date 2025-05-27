From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gz-math: init at 9.1.0
Date: Tue, 27 May 2025 11:24:22 +0000
Message-ID: <401753.rc2108928877@nixpkgs.nixlore.dev>
In-Reply-To: <401753.patch.5c150cdfc914@nixpkgs.nixlore.dev>
References: <401753@nixpkgs.nixlore.dev> <401753.patch.5c150cdfc914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401753#discussion_r2108928877
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-math/package.nix b/pkgs/by-name/gz/gz-math/package.nix
> @@ -0,0 +1,153 @@
> [...]
> +          if [ -f src/CMakeLists.txt ]; then
> +            substituteInPlace src/CMakeLists.txt \
> +              --replace-fail "add_subdirectory(python_pybind11)" "# add_subdirectory(python_pybind11)"
> +          fi
> +    '';
> +
> +  # Add Python outputs when enabled
> +  outputs = [ "out" ] ++ lib.optionals enablePython [ "python" ];

I'm a bit surprised to see an optional "python" output; I've got a module myself that allows for Python bindings to be created, and this wasn't necessary (see `nlopt/default.nix` and `nlopt/package.nix`)
What was the cause for this?
