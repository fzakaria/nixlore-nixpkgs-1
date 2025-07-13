From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: modernize Python package pytest flags and move away from `pytestFlagsArray`
Date: Sun, 13 Jul 2025 11:56:27 +0000
Message-ID: <424782.rc2203365582@nixpkgs.nixlore.dev>
In-Reply-To: <424782.patch.624897829bf5@nixpkgs.nixlore.dev>
References: <424782@nixpkgs.nixlore.dev> <424782.patch.624897829bf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424782#discussion_r2203365582
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/reproject/default.nix b/pkgs/development/python-modules/reproject/default.nix
> @@ -58,14 +58,20 @@ buildPythonPackage rec {
> [...]
>      # prevent "'filterwarnings' not found in `markers` configuration option" error
> -    "-o 'markers=filterwarnings'"
> +    "-omarkers=filterwarnings"
> +  ];
> +
> +  enabledTestPaths = [
> +    "build/lib*"
> +  ];

Do we really support globs in `enabledTestPaths`? I didn't check the implementation, but I remember that we used `--ignore-glob` for the disabled part - but I don't immediately remember the equivalent for the enable path?
