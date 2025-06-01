From: "cybardev" <cybardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pyrefly: init at 0.17.1
Date: Sun, 01 Jun 2025 21:42:38 +0000
Message-ID: <412863.c2927943789@nixpkgs.nixlore.dev>
In-Reply-To: <412863@nixpkgs.nixlore.dev>
References: <412863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412863#issuecomment-2927943789
X-GitHub-Login: cybardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@QuiNzX shared this code that uses `buildPythonPackage` instead, doesn't need us to vendor the lockfile (because PyPI has it), and would be simpler to maintain:

`pyrefly/package.nix`
```nix
{
  lib,
  python3,
  fetchPypi,
  rustPlatform,
  maturin,
}:
python3.pkgs.buildPythonPackage rec {
  pname = "pyrefly";
  version = "0.17.1";
  format = "pyproject";

  src = fetchPypi {
    inherit pname version;
    hash = "sha256-w4ivRtmApXiXQT95GI4vvYBop7yxdbbkpW+YTyFtgXM=";
  };

  cargoDeps = rustPlatform.fetchCargoVendor {
    inherit src;
    hash = "sha256-Op5ueVkzZTiJ1zeBGVi8oeLcfSzXMYfk5zEg4OGyA5g=";
  };

  build-system = [ maturin ];

  nativeBuildInputs = with rustPlatform; [
    cargoSetupHook
    maturinBuildHook
  ];

  # requires unstable rust features
  env.RUSTC_BOOTSTRAP = 1;

  meta = with lib; {
    description = "A fast type checker and IDE for Python";
    homepage = "https://github.com/facebook/pyrefly";
    license = lib.licenses.mit;
    mainProgram = "pyrefly";
    platforms = lib.platforms.linux ++ lib.platforms.darwin;
    maintainers = with lib.maintainers; [ cybardev ];
  };
}
```
The caveat being, with `buildRustPackage` we only produced a single binary (`result/bin/pyrefly`) but with this we also produce a `result/lib` which contains a bunch of Python stuff. Not sure what to prioritize here - maintainability, or package size for user?
