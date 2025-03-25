From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: 1.50.0 -> 1.52.0
Date: Tue, 25 Mar 2025 05:41:59 +0000
Message-ID: <392971.rc2011348796@nixpkgs.nixlore.dev>
In-Reply-To: <392971.patch.4c9865f47a93@nixpkgs.nixlore.dev>
References: <392971@nixpkgs.nixlore.dev> <392971.patch.4c9865f47a93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392971#discussion_r2011348796
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
> @@ -51,9 +51,7 @@ buildPythonPackage rec {
>      git config --global user.name "nixpkgs"
>      git commit -m "workaround setuptools-scm"
>  
> -    substituteInPlace pyproject.toml \
> -      --replace-fail 'requires = ["setuptools==75.6.0", "setuptools-scm==8.1.0", "wheel==0.45.1", "auditwheel==6.2.0"]' \
> -                     'requires = ["setuptools", "setuptools-scm", "wheel"]'
> +    sed -i -e 's/requires = \["setuptools==.*", "setuptools-scm==.*", "wheel==.*", "auditwheel==.*"\]/requires = ["setuptools", "setuptools-scm", "wheel"]/' pyproject.toml

The versions are updated almost every release so substitute is not suitable here
