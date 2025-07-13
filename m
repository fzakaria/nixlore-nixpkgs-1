From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: modernize Python package pytest flags and move away from `pytestFlagsArray`
Date: Sun, 13 Jul 2025 11:46:08 +0000
Message-ID: <424782.rc2203362603@nixpkgs.nixlore.dev>
In-Reply-To: <424782.patch.624897829bf5@nixpkgs.nixlore.dev>
References: <424782@nixpkgs.nixlore.dev> <424782.patch.624897829bf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424782#discussion_r2203362603
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/graspologic/default.nix b/pkgs/development/python-modules/graspologic/default.nix
> @@ -73,17 +73,21 @@ buildPythonPackage rec {
> [...]
> +    "docs"
> +
>      # SIGABRT
>      "tests/test_plot.py"
>      "tests/test_plot_matrix.py"
> +
> +    "tests/test_sklearn.py"
>    ];

These were previously ignored unconditionally, but now behind the darwin flag. On purpose?
