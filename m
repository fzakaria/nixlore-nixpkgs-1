From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.property-cached: init at 1.6.4
Date: Fri, 27 Jun 2025 16:23:02 +0000
Message-ID: <417884.rc2172380182@nixpkgs.nixlore.dev>
In-Reply-To: <417884.rc2172090654@nixpkgs.nixlore.dev>
References: <417884@nixpkgs.nixlore.dev> <417884.rc2172090654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417884#discussion_r2172380182
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/property-cached/default.nix b/pkgs/development/python-modules/property-cached/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    # https://github.com/althonos/property-cached/pull/118
> +    rm -rf tests/test_coroutine_cached_property.py tests/test_async_cached_property.py
> +
> +    # Remove use of pkg_resources
> +    substituteInPlace property_cached/__init__.py \
> +      --replace-fail 'import pkg_resources' "" \
> +      --replace-fail '__version__ = ' '__version__ = "${version}" # '
> +  '';

By using `disabledTestPaths` and witih `setuptools` providing `pkg_resources`, I found I can remove this `postPatch` altogether. Thanks for prompting me to take another look at this.
