From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add the conda package manager
Date: Sun, 31 Mar 2024 16:43:52 +0000
Message-ID: <296461.rc1545733898@nixpkgs.nixlore.dev>
In-Reply-To: <296461.patch.b94894662332@nixpkgs.nixlore.dev>
References: <296461@nixpkgs.nixlore.dev> <296461.patch.b94894662332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296461#discussion_r1545733898
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libmambapy/default.nix b/pkgs/development/python-modules/libmambapy/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  '';
> +
> +  # patch needed to fix setuptools errors
> +  # see these for reference
> +  # https://stackoverflow.com/questions/72294299/multiple-top-level-packages-discovered-in-a-flat-layout
> +  # https://github.com/pypa/setuptools/issues/3197#issuecomment-1078770109
> +  patchPhase = ''
> +    substituteInPlace libmambapy/setup.py --replace-warn  "setuptools.setup()" "setuptools.setup(py_modules=[])"

- Style/convention: `{pre,post}Patch` and `patchPhase` should go immediately after `src`
- Don't override the default `patchPhase`, instead call `substituteInPlace` from the `postPatch` hook
