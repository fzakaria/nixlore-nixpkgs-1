From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: Build as a standalone without Python
Date: Sat, 23 Nov 2024 05:50:51 +0000
Message-ID: <357113.c2495334492@nixpkgs.nixlore.dev>
In-Reply-To: <357113@nixpkgs.nixlore.dev>
References: <357113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357113#issuecomment-2495334492
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The zstd example you're pointing to is a wrapper around the zstd binary and this is a completely different situation.

You should be comparing the situation with other maturin builds:
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/adblock/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/ahocorasick-rs/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/base2048/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/biliass/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/blake3/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/bytewax/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/clarabel/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/cmsis-pack-manager/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/cramjam/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/cryptography/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/css-inline/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/datafusion/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/dbt-extractor/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/deltalake/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/evtx/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/fastcrc/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/flaxlib/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/glean-sdk/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/graspologic-native/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/hf-transfer/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/jellyfish/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/jiter/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/johnnycanencrypt/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/kornia-rs/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/kurbopy/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/lancedb/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/lzallright/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/mitmproxy-rs/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/netifaces2/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/nh3/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/nutils-poly/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/nutpie/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/orjson/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/pdoc-pyo3-sample-library/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/pendulum/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/polars/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/primp/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/py-bip39-bindings/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/py-sr25519-bindings/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/pycddl/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/pycrdt/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/pydantic-core/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/pyheck/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/pylance/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/pyperscan/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/pysequoia/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/python-bidi/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/python-calamine/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/python-flirt/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/qcs-api-client-common/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/qcs-sdk-python/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/quil/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/regress/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/rerun-sdk/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/rpds-py/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/rtoml/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/ruff-api/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/safetensors/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/setuptools-rust/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/sourmash/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/tokenizers/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/wasmer/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/watchfiles/default.nix
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/y-py/default.nix
 
Any single one of those can be built without python. That doesn't mean we should side-step the original build system and make up our own. Those tools also provide python APIs (and both `ruff` and `uv` do) and we should retain them.
