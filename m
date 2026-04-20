From: "taylorhoward92" <taylorhoward92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gz-math: init at 9.1.0
Date: Mon, 20 Apr 2026 10:29:42 +0000
Message-ID: <401753.rc3109970489@nixpkgs.nixlore.dev>
In-Reply-To: <401753.patch.5c150cdfc914@nixpkgs.nixlore.dev>
References: <401753@nixpkgs.nixlore.dev> <401753.patch.5c150cdfc914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401753#discussion_r3109970489
X-GitHub-Login: taylorhoward92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-math/package.nix b/pkgs/by-name/gz/gz-math/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +  '';
> +
> +  # Set up Ruby environment for tests - fixed syntax
> +  preCheck = ''
> +    export RUBYLIB="$out/lib/ruby/site_ruby/''${RUBY_VERSION}/:''${RUBYLIB}"
> +  '';
> +
> +  outputs = [ "out" ] ++ lib.optionals withPython [ "python" ];

**Non-idiomatic Python multi-output.** Building Python bindings as a second output of the C++ derivation means every consumer of `pkgs.gz-math` pays for Python deps in the closure, even with `withPython = false`. The nixpkgs convention is a separate `pkgs/development/python-modules/gz-math/default.nix` that wraps `toPythonModule` and copies from `$out/lib/python`.

See my [`python-modules/gz-math/default.nix`](https://github.com/NixOS/nixpkgs/pull/505237/files#diff-b4609d4b579fc911999f349972d5ddbd7cedbe5f232fce478aed164f5599ad3a) — keeps `pkgs.gz-math` pure C++ and exposes `python3Packages.gz-math` as a thin wrapper with an `import gz.math` smoke test. Also lets us avoid `postInstall` copy logic.
