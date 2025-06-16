From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pytestCheckHook: reference to installed site packgaes by default
Date: Mon, 16 Jun 2025 14:08:40 +0000
Message-ID: <417079.c2976811556@nixpkgs.nixlore.dev>
In-Reply-To: <417079@nixpkgs.nixlore.dev>
References: <417079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417079#issuecomment-2976811556
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll test the followings, then:

```bash
nix build --no-link --print-out-paths -L --impure --expr '
let
  urlNixpkgs = "github:NixOS/nixpkgs";
  nixpkgsBase = builtins.getFlake "${urlNixpkgs}/nixos-unstable";
  lib = nixpkgsBase.lib;
  pkgs = nixpkgsBase.legacyPackages.${builtins.currentSystem};
  nixpkgsChanged = builtins.getFlake "${urlNixpkgs}/refs/pull/417079/head";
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
