From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pytestCheckHook: reference to installed site packgaes by default
Date: Mon, 16 Jun 2025 09:53:45 +0000
Message-ID: <417079.c2975878918@nixpkgs.nixlore.dev>
In-Reply-To: <417079@nixpkgs.nixlore.dev>
References: <417079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417079#issuecomment-2975878918
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could someone help test `python3Packages.dtw-python` after this change?

I mean,

```sh
nix build --impure --no-link --print-out-paths -L --expr '(builtins.getFlake "github:NixOS/nixpkgs/refs/pull/417079/head").legacyPackages.${builtins.currentSystem}.python3Packages.dtw-python.overridePythonAttrs (_: { preCheck = ""; })'
```

versus

```sh
nix build --impure --no-link --print-out-paths -L --expr '(builtins.getFlake "github:NixOS/nixpkgs").legacyPackages.${builtins.currentSystem}.python3Packages.dtw-python.overridePythonAttrs (_: { preCheck = ""; })'
```
