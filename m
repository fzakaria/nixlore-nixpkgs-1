From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyrefly: 0.17.1 -> 0.20.2; refactor
Date: Thu, 31 Jul 2025 13:44:12 +0000
Message-ID: <417968.rc2245446886@nixpkgs.nixlore.dev>
In-Reply-To: <417968.rc2172186028@nixpkgs.nixlore.dev>
References: <417968@nixpkgs.nixlore.dev> <417968.rc2172186028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417968#discussion_r2245446886
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyrefly/package.nix b/pkgs/by-name/py/pyrefly/package.nix
> @@ -1,36 +1,26 @@
> [...]
> -    hash = "sha256-Op5ueVkzZTiJ1zeBGVi8oeLcfSzXMYfk5zEg4OGyA5g=";
> -  };
> -
> -  build-system = [ maturin ];
> -
> -  nativeBuildInputs = with rustPlatform; [
> -    cargoSetupHook
> -    maturinBuildHook

Package does not ship any Python code:
```
.
./bin
./bin/pyrefly
./lib
./lib/python3.13
./lib/python3.13/site-packages
./lib/python3.13/site-packages/rust-toolchain
./lib/python3.13/site-packages/pyrefly-0.17.1.dist-info
./lib/python3.13/site-packages/pyrefly-0.17.1.dist-info/RECORD
./lib/python3.13/site-packages/pyrefly-0.17.1.dist-info/METADATA
./lib/python3.13/site-packages/pyrefly-0.17.1.dist-info/WHEEL
./nix-support
./nix-support/propagated-build-inputs
```

But it does ship a packaging bug: `./lib/python3.13/site-packages/rust-toolchain` which could break some environment composition.
This PR also fixes that.
