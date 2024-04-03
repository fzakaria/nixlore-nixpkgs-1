From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add the conda package manager
Date: Wed, 03 Apr 2024 08:02:03 +0000
Message-ID: <296461.rc1549150343@nixpkgs.nixlore.dev>
In-Reply-To: <296461.patch.1335025b1f90@nixpkgs.nixlore.dev>
References: <296461@nixpkgs.nixlore.dev> <296461.patch.1335025b1f90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296461#discussion_r1549150343
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/conda-libmamba-solver/default.nix b/pkgs/development/python-modules/conda-libmamba-solver/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    repo = "conda-libmamba-solver";
> +    rev = version;
> +    hash = "sha256-vsUYrDVNMKHd3mlaAFYCP4uPQ9HxeKsose5O8InaMcE=";
> +  };
> +
> +  nativeBuildInputs = [
> +    pythonRelaxDepsHook
> +    hatchling

There's a new, cleaner, interface to `buildPythonPackage`: https://nixos.org/manual/nixpkgs/unstable/#handling-dependencies

`hatchling` would go in `build-system = [ ... ]`, and `propagatedBuildInputs` would be replaced with `dependencies`; this is not just about names, but also about supporting the future transition to a different way to handle python `dependencies`
