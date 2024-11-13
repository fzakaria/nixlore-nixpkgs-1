From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.brian2: fix build
Date: Wed, 13 Nov 2024 19:27:59 +0000
Message-ID: <355662.rc1841046958@nixpkgs.nixlore.dev>
In-Reply-To: <355662.patch.f70f1c7be0c7@nixpkgs.nixlore.dev>
References: <355662@nixpkgs.nixlore.dev> <355662.patch.f70f1c7be0c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355662#discussion_r1841046958
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/brian2/default.nix b/pkgs/development/python-modules/brian2/default.nix
> @@ -23,14 +26,32 @@ buildPythonPackage rec {
> [...]
> -    numpy
> +    numpy_2
>      pyparsing
>      setuptools
> +    setuptools_scm
> +    scipy
>      sympy
>    ];

Are we sure that `setuptools-scm` is a runtime requirements? Upstream mention `packaging` in their `pyproject.toml` (https://github.com/brian-team/brian2/blob/2.7.1/pyproject.toml#L9C1-L17C17) file.
