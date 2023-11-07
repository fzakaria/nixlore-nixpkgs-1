From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mujoco: 2.3.7 -> 3.0.1, add Python bindings
Date: Tue, 07 Nov 2023 19:58:19 +0000
Message-ID: <266099.rc1385483020@nixpkgs.nixlore.dev>
In-Reply-To: <266099.rc1385452519@nixpkgs.nixlore.dev>
References: <266099@nixpkgs.nixlore.dev> <266099.rc1385452519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266099#discussion_r1385483020
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/robotics/mujoco/default.nix b/pkgs/applications/science/robotics/mujoco/default.nix
> @@ -1,122 +1,236 @@
> [...]
> +    };
> +  };
> +
> +  python-bindings = python3Packages.buildPythonPackage rec {
> +    inherit pname version;
> +    format = "pyproject";
> +
> +    src = fetchPypi {

Because the PyPi tarball is impurely built via [`python/make_sdist.sh`](https://github.com/google-deepmind/mujoco/blob/main/python/make_sdist.sh) in the project's CI. I suppose it can be patched, but it was nothing I wanted to handle this first pass.
