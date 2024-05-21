From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.symengine: fix build
Date: Tue, 21 May 2024 07:55:10 +0000
Message-ID: <313188.rc1607817543@nixpkgs.nixlore.dev>
In-Reply-To: <313188.rc1607701210@nixpkgs.nixlore.dev>
References: <313188@nixpkgs.nixlore.dev> <313188.rc1607701210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313188#discussion_r1607817543
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/symengine/default.nix b/pkgs/development/python-modules/symengine/default.nix
> @@ -1,18 +1,20 @@
> [...]
> +  setuptools,
>  }:
>  
>  buildPythonPackage rec {
>    pname = "symengine";
>    version = "0.11.0";
> -  format = "setuptools";
> +  build-system = [ setuptools ];

The document says,
> Note that the pyproject format falls back to using setuptools, so you can use pyproject = true even if the package only has a setup.py. 

> When unset, the legacy setuptools hooks are used for backwards compatibility.

see also https://pip.pypa.io/en/stable/reference/build-system/pyproject-toml/#fallback-behaviour
