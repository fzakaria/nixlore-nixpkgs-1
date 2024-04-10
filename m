From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.labelbox: 3.65 -> 3.67.0
Date: Wed, 10 Apr 2024 11:03:17 +0000
Message-ID: <302841.rc1559249846@nixpkgs.nixlore.dev>
In-Reply-To: <302841.rc1557902067@nixpkgs.nixlore.dev>
References: <302841@nixpkgs.nixlore.dev> <302841.rc1557902067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302841#discussion_r1559249846
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/labelbox/default.nix b/pkgs/development/python-modules/labelbox/default.nix
> @@ -74,12 +85,12 @@ buildPythonPackage rec {
> [...]
> +  ] ++ optional-dependencies.data;
>  
>    # disable pytest_plugins which requires `pygeotile`
>    preCheck = ''
>      substituteInPlace tests/conftest.py \
> -      --replace "pytest_plugins" "_pytest_plugins"
> +      --replace-fail "pytest_plugins" "_pytest_plugins"
>    '';

fixed in https://github.com/NixOS/nixpkgs/pull/302841/commits/fbea5e488ac46e64d55b99f785adb2f6d4f49b82
