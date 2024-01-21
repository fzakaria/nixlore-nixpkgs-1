From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages.scipy: 1.11.4 -> 1.12.0
Date: Sun, 21 Jan 2024 18:14:01 +0000
Message-ID: <282506.rc1461031526@nixpkgs.nixlore.dev>
In-Reply-To: <282506.patch.83fc2070ecf1@nixpkgs.nixlore.dev>
References: <282506@nixpkgs.nixlore.dev> <282506.patch.83fc2070ecf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282506#discussion_r1461031526
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -75,13 +78,11 @@ in buildPythonPackage {
> [...]
> +  # configurePhase, so we pass on it.
>    postPatch = ''
>      substituteInPlace pyproject.toml \
> -      --replace 'meson-python>=0.12.1,<0.15.0' 'meson-python' \
> -      --replace 'numpy==' 'numpy>=' \
> -      --replace "pybind11>=2.10.4,<2.11.1" "pybind11>=2.10.4,<2.12.0" \
> -      --replace 'wheel<0.41.0' 'wheel'
> +      --replace-fail 'numpy==' 'numpy>=' \

Can we use pythonRelaxDepsHook here?
