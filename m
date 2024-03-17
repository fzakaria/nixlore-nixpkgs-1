From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add the conda package manager
Date: Sun, 17 Mar 2024 00:48:20 +0000
Message-ID: <296461.rc1527385854@nixpkgs.nixlore.dev>
In-Reply-To: <296461.rc1527380174@nixpkgs.nixlore.dev>
References: <296461@nixpkgs.nixlore.dev> <296461.rc1527380174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296461#discussion_r1527385854
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libmambapy/default.nix b/pkgs/development/python-modules/libmambapy/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +, ...
> +}:
> +buildPythonPackage rec {
> +  pname = "libmambapy";
> +  version = "1.5.7";
> +  pyproject = true;
> +  nativeBuildInputs = [ cmake ninja breakpointHook ];
> +  buildInputs = [ python libmamba pybind11 ];

> I thought nativeBuildInputs was only used for runtime executables

Yes, it's for the code that is to be executed during the build/on the build platform.

Python is executed by pybind11's cmake rules, and I think so is pybind11... As to whether `pkgsBuildHost.python3Packages.python` would come with the host's libpython... I'm really not sure. Idk how much of python-for-cross is actually functional

People have been putting `pybind11` in `nativeBuildInputs` afaik (e.g. looking now at `torch/default.nix`)
