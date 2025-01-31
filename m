From: "PrestonHager" <PrestonHager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.lintrunner: init at 0.12.7
Date: Fri, 31 Jan 2025 22:24:22 +0000
Message-ID: <377405.rc1938047571@nixpkgs.nixlore.dev>
In-Reply-To: <377405.rc1933860339@nixpkgs.nixlore.dev>
References: <377405@nixpkgs.nixlore.dev> <377405.rc1933860339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377405#discussion_r1938047571
X-GitHub-Login: PrestonHager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lintrunner/default.nix b/pkgs/development/python-modules/lintrunner/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  maturin,
> +  rustPlatform,
> +  cargo,
> +  rustc,
> +  python,
> +}:
> +
> +buildPythonPackage rec {

It is an application, I've used `buildPythonApplication` instead of `buildPythonPackage`. The typical way to install the application is via `pip`, should the package then be referenced/placed in the python top-level packages? This way it can be installed using `python3Packages.lintrunner` instead of the package name `lintrunner`, or is this bad practice?
