From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.wgpu-py: 0.21.1 -> 0.22.2
Date: Sun, 11 May 2025 10:08:18 +0000
Message-ID: <402163.rc2083474479@nixpkgs.nixlore.dev>
In-Reply-To: <402163.patch.cbec98198257@nixpkgs.nixlore.dev>
References: <402163@nixpkgs.nixlore.dev> <402163.patch.cbec98198257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402163#discussion_r2083474479
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wgpu-py/default.nix b/pkgs/development/python-modules/wgpu-py/default.nix
> @@ -96,66 +98,62 @@ buildPythonPackage rec {
> [...]
> -            WGPU_LIB_PATH=${wgpu-native}/lib/libwgpu_native${stdenv.hostPlatform.extensions.library} \
> -              pytest -v ${wgpu-py.src}/tests_mem
> -          '';
> -          nativeBuildInputs = [ wgpu-py ] ++ nativeCheckInputs;
> -        };
> -      };
> -  };
> +    );

Wouldn't an override of `checkPhase` be more appropriate here?

```nix
checkPhase = ''
  runHook preCheck

  export WGPU_LIB_PATH="${wgpu-native}/lib/libwgpu_native${stdenv.hostPlatform.extensions.library}"
  pytest -v tests
  pytest -v examples
  pytest -v codegen
  pytest -v tests_mem

  runHook postCheck
'';
```
