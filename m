From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.wgpu-py: 0.21.1 -> 0.22.2
Date: Sun, 11 May 2025 19:12:10 +0000
Message-ID: <402163.rc2083598189@nixpkgs.nixlore.dev>
In-Reply-To: <402163.rc2083474479@nixpkgs.nixlore.dev>
References: <402163@nixpkgs.nixlore.dev> <402163.rc2083474479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402163#discussion_r2083598189
X-GitHub-Login: bengsparks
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

Doing the second suggestion will remove any possibility of overriding the installed wgpu-native library though.
Is it still worth it?
