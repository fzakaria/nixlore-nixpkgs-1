From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gz-math: init at 9.1.0
Date: Sun, 10 Aug 2025 13:57:56 +0000
Message-ID: <401753.rc2265298101@nixpkgs.nixlore.dev>
In-Reply-To: <401753.rc2108928877@nixpkgs.nixlore.dev>
References: <401753@nixpkgs.nixlore.dev> <401753.rc2108928877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401753#discussion_r2265298101
X-GitHub-Login: Guelakais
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

Done
