From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rockcraft: init at 1.2.2
Date: Tue, 26 Mar 2024 10:49:03 +0000
Message-ID: <295646.rc1538996096@nixpkgs.nixlore.dev>
In-Reply-To: <295646.rc1538128099@nixpkgs.nixlore.dev>
References: <295646@nixpkgs.nixlore.dev> <295646.rc1538128099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295646#discussion_r1538996096
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/craft-providers/default.nix b/pkgs/development/python-modules/craft-providers/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    substituteInPlace craft_providers/__init__.py \
> +      --replace-fail "dev" "${version}"
> +
> +    # The urllib3 incompat: https://github.com/msabramo/requests-unixsocket/pull/69
> +    # This is already patched in nixpkgs.
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "setuptools==67.8.0" "setuptools" \
> +      --replace-fail "urllib3<2" "urllib3"

I can't seem to make that work with pyproject.toml projects - tried a bunch of different configs with it in this project and couldn't make it happen.
