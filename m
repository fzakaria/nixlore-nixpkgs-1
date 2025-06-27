From: "cybardev" <cybardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyrefly: 0.17.1 -> 0.20.2; refactor
Date: Fri, 27 Jun 2025 16:22:14 +0000
Message-ID: <417968.rc2172378562@nixpkgs.nixlore.dev>
In-Reply-To: <417968.rc2172186028@nixpkgs.nixlore.dev>
References: <417968@nixpkgs.nixlore.dev> <417968.rc2172186028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417968#discussion_r2172378562
X-GitHub-Login: cybardev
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

I don't think it needs any Python files. It's a Rust program, not a Python one. The only reason we were using Maturin previously is cuz we were building from PyPI (upstream uses Maturin so it can be `pip install`-ed). It can be built normally by running `cargo build` in the `pyrefly` subdirectory. It's also been tested in actual usage, and works as expected.
