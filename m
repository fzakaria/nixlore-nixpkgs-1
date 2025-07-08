From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pymatgen: disable test that crashes on Darwin
Date: Tue, 08 Jul 2025 04:18:01 +0000
Message-ID: <422968.rc2191438574@nixpkgs.nixlore.dev>
In-Reply-To: <422968.rc2191271777@nixpkgs.nixlore.dev>
References: <422968@nixpkgs.nixlore.dev> <422968.rc2191271777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422968#discussion_r2191438574
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymatgen/default.nix b/pkgs/development/python-modules/pymatgen/default.nix
> @@ -176,6 +177,10 @@ buildPythonPackage rec {
>      # Crash when running the pmg command
>      # Critical error: required built-in appearance SystemAppearance not found
>      "tests/cli/test_pmg_plot.py"
> +
> +    # attempt to insert nil object from objects[1]
> +    # https://github.com/materialsproject/pymatgen/issues/4452
> +    "tests/io/abinit/test_abitimer.py"

No worries. The Hydra builders use `sandbox = false` but also run headless so many of the system UI affordances aren't available. (This failure is all about the rendering subsystem.)
