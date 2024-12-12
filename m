From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.splunk-sdk: init at 2.1.0
Date: Thu, 12 Dec 2024 07:09:34 +0000
Message-ID: <364328.rc1881495989@nixpkgs.nixlore.dev>
In-Reply-To: <364328.rc1881449590@nixpkgs.nixlore.dev>
References: <364328@nixpkgs.nixlore.dev> <364328.rc1881449590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364328#discussion_r1881495989
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/splunk-sdk/default.nix b/pkgs/development/python-modules/splunk-sdk/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "splunk";
> +    repo = "splunk-sdk-python";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-N+QQ4DSkx7yakROhcJ2ISXPWFa7BXDeSUULNquhDPrg=";
> +  };
> +
> +  build-system = [ setuptools ];

> more *technically* correct

What does this mean?
If it means that there is no pyproject.toml, it is correct without changing it because it is specified to fall back to using setuptools as the build-system.

https://setuptools.pypa.io/en/latest/build_meta.html#what-is-it
> Note that if there is no pyproject.toml file or the build-backend parameter is not defined, then the fall-back behaviour is to use setuptools.
