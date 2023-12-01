From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: 1.38.0 -> 1.40.0
Date: Fri, 01 Dec 2023 10:33:49 +0000
Message-ID: <269658.rc1411910117@nixpkgs.nixlore.dev>
In-Reply-To: <269658.rc1411559711@nixpkgs.nixlore.dev>
References: <269658@nixpkgs.nixlore.dev> <269658.rc1411559711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269658#discussion_r1411910117
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
> @@ -46,10 +48,13 @@ buildPythonPackage rec {
> [...]
> -      --replace "wheel==0.38.1" "wheel>=0.37.1"
> +      --replace "setuptools-scm==8.0.4" "setuptools-scm" \
> +      --replace "wheel==0.41.2" "wheel"
> +
> +    substituteInPlace pyproject.toml \
> +      --replace 'requires = ["setuptools==68.2.2", "setuptools-scm==8.0.4", "wheel==0.41.2", "auditwheel==5.4.0"]' \
> +                'requires = ["setuptools", "setuptools-scm", "wheel", "auditwheel"]' \
> +      --replace 'version_file = "playwright/_repo_version.py"' ""

Right, sorry. @dotlambda hot-fixed this in https://github.com/NixOS/nixpkgs/commit/1843618d4861d1e6b36f544fa63a7acd28af3dc6 

I already had opened up a PR for setuptools-scm in https://github.com/NixOS/nixpkgs/pull/270682 which should be included in the upcoming python batch upgrade https://github.com/NixOS/nixpkgs/projects/39
