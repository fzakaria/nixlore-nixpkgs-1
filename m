From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add the conda package manager
Date: Sun, 17 Mar 2024 10:59:02 +0000
Message-ID: <296461.rc1527473062@nixpkgs.nixlore.dev>
In-Reply-To: <296461.rc1527380174@nixpkgs.nixlore.dev>
References: <296461@nixpkgs.nixlore.dev> <296461.rc1527380174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296461#discussion_r1527473062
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

Libmamba was placed in `buildInputs` correctly, I'm pretty sure you just link the library to be executed on the host platform (i.e. after the build). As for the new error, I suppose it's because of `targetOffset` in https://github.com/NixOS/nixpkgs/blob/f471be9644f3ab2f3cb868de1787ab70a537b0e7/pkgs/by-name/cm/cmake/setup-hook.sh#L146, but I'm not sure and it's not relevant either
