From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ankipandas: init at 0.3.15
Date: Thu, 25 Apr 2024 18:07:38 +0000
Message-ID: <304957.rc1579920830@nixpkgs.nixlore.dev>
In-Reply-To: <304957.patch.bcbb86ec7a77@nixpkgs.nixlore.dev>
References: <304957@nixpkgs.nixlore.dev> <304957.patch.bcbb86ec7a77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304957#discussion_r1579920830
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ankipandas/default.nix b/pkgs/development/python-modules/ankipandas/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +, pytest-cov
> +, randomfiletree
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "ankipandas";
> +  version = "0.3.15";
> +  format = "setuptools";

Instead of setting `format` you could do `pyproject = true` here and explicitly add `setuptools` as a build-time dependency.

Note: build-time python deps should no longer go into `nativeBuildInputs = [...]`,
but instead into `build-system = [...]`
