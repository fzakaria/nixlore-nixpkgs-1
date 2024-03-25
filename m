From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rockcraft: init at 1.2.2
Date: Mon, 25 Mar 2024 19:27:58 +0000
Message-ID: <295646.rc1538128099@nixpkgs.nixlore.dev>
In-Reply-To: <295646.patch.bbc690a0dffa@nixpkgs.nixlore.dev>
References: <295646@nixpkgs.nixlore.dev> <295646.patch.bbc690a0dffa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295646#discussion_r1538128099
X-GitHub-Login: SuperSandro2000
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

Can we use relaxDepsHook here?
