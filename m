From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pytestCheckHook: prioritise installed modules over source ones in the build directory
Date: Wed, 18 Jun 2025 13:10:16 +0000
Message-ID: <417836.c2984153117@nixpkgs.nixlore.dev>
In-Reply-To: <417836@nixpkgs.nixlore.dev>
References: <417836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417836#issuecomment-2984153117
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on the `master` branch by overriding the `dtw-python` minus the `cd $out` workaround to use the changed `pytestCheckHook` on x86_64-linux NixOS.

This works:
```bash
nix build --no-link --print-out-paths -L --impure --expr '
let
  urlNixpkgs = "github:NixOS/nixpkgs";
  nixpkgsBase = builtins.getFlake "${urlNixpkgs}/nixos-unstable";
  lib = nixpkgsBase.lib;
  pkgs = nixpkgsBase.legacyPackages.${builtins.currentSystem};
  nixpkgsChanged = builtins.getFlake "${urlNixpkgs}/refs/pull/417836/head";
  python3PackagesHooks = (
    pkgs.python3.override {
      packageOverrides = import "${nixpkgsChanged}/pkgs/development/interpreters/python/hooks/default.nix";
    }
  ).pkgs;
in (
  pkgs.python3Packages.dtw-python.override {
    inherit (python3PackagesHooks) pytestCheckHook;
  }
).overridePythonAttrs (_: {
  preCheck = "";
})
'
```

This fails:
```bash
nix build --no-link --print-out-paths -L --impure --expr '
let
  urlNixpkgs = "github:NixOS/nixpkgs";
  nixpkgsBase = builtins.getFlake "${urlNixpkgs}/nixos-unstable";
  lib = nixpkgsBase.lib;
  pkgs = nixpkgsBase.legacyPackages.${builtins.currentSystem};
in
pkgs.python3Packages.dtw-python.overridePythonAttrs (_: {
  preCheck = "";
})
'
```
