From: "PrestonHager" <PrestonHager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.lintrunner: init at 0.12.7
Date: Fri, 31 Jan 2025 22:31:37 +0000
Message-ID: <377405.rc1938052257@nixpkgs.nixlore.dev>
In-Reply-To: <377405.rc1933867816@nixpkgs.nixlore.dev>
References: <377405@nixpkgs.nixlore.dev> <377405.rc1933867816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377405#discussion_r1938052257
X-GitHub-Login: PrestonHager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lintrunner/default.nix b/pkgs/development/python-modules/lintrunner/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  nativeBuildInputs = [
> +    maturin
> +    rustPlatform.cargoSetupHook
> +    rustPlatform.maturinBuildHook
> +    cargo
> +    rustc
> +  ];
> +

Since it's an application, there's no imports to check with python. It's written in rust, should I run `cargo test` under the package to ensure tests? Not quite the same as testing the installed binary, but testing the application code functionality itself.
