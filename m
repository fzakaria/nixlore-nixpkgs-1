From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tsfresh: 0.20.3 -> 0.21.0
Date: Thu, 10 Jul 2025 14:55:51 +0000
Message-ID: <416446.rc2197979992@nixpkgs.nixlore.dev>
In-Reply-To: <416446.rc2182605494@nixpkgs.nixlore.dev>
References: <416446@nixpkgs.nixlore.dev> <416446.rc2182605494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416446#discussion_r2197979992
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tsfresh/default.nix b/pkgs/development/python-modules/tsfresh/default.nix
> @@ -47,6 +49,7 @@ buildPythonPackage rec {
>    ];
>  
>    dependencies = [
> +    setuptools

Yeah, with what you describe, `setuptools` should indeed be in `dependencies`, and actually the upstream project is in error for not including `setuptools` in its declared dependencies (FawltyDeps would have caught this, dammit... 😅).

I believe this specific case is actually quite common, as `setuptools` (which provides the `setuptools` and `pkg_resources` import names) used to be auto-installed into any new virtualenvs ([until Python 3.12](https://packaging.python.org/en/latest/tutorials/installing-packages/#creating-virtual-environments)), so a missing dependency declaration would typically go unnoticed.
