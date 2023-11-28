From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: 1.38.0 -> 1.40.0
Date: Tue, 28 Nov 2023 16:37:10 +0000
Message-ID: <269658.rc1408063342@nixpkgs.nixlore.dev>
In-Reply-To: <269658.rc1407978500@nixpkgs.nixlore.dev>
References: <269658@nixpkgs.nixlore.dev> <269658.rc1407978500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269658#discussion_r1408063342
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
> @@ -46,10 +46,13 @@ buildPythonPackage rec {
> [...]
> -      --replace "greenlet==2.0.1" "greenlet>=2.0.1" \
> -      --replace "pyee==8.1.0" "pyee>=8.1.0" \
> -      --replace "setuptools-scm==7.0.5" "setuptools-scm>=7.0.5" \
> -      --replace "wheel==0.38.1" "wheel>=0.37.1"
> +      --replace "greenlet==3.0.1" "greenlet>=3.0.1" \
> +      --replace "pyee==11.0.1" "pyee>=11.0.1" \
> +      --replace "setuptools-scm==8.0.4" "setuptools-scm" \
> +      --replace "wheel==0.41.2" "wheel"

Yes, this only works for runtime dependencies, which are specified in the `Require-Dist metadata fields.

Migrating to PEP517 builds is something that needs to happen at some point down the road, so I'd rather we do it now than later.
