From: "aryanjassal" <aryanjassal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `python3Packages.jaxlibWithCuda`
Date: Mon, 24 Jun 2024 02:29:39 +0000
Message-ID: <296737.c2185472893@nixpkgs.nixlore.dev>
In-Reply-To: <296737@nixpkgs.nixlore.dev>
References: <296737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296737#issuecomment-2185472893
X-GitHub-Login: aryanjassal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a similar problem when I'm trying to compile `jaxlibWithCuda`.

```console
[user@system:~/jax]# nix develop
warning: updating lock file '/root/jax/flake.lock':
• Updated input 'nixpkgs':
    'github:nixos/nixpkgs/70bdadeb94ffc8806c0570eb5c2695ad29f0e421' (2024-01-03)
  → 'github:nixos/nixpkgs/a71e967ef3694799d0c418c98332f7ff4cc5f6af' (2024-06-22)
trace: warning: cudaPackages.autoAddDriverRunpath is deprecated, use pkgs.autoAddDriverRunpath instead
error: hash mismatch in fixed-output derivation '/nix/store/hsqlgbs9adm65rxxwwzdfp7lmg2i49dv-bazel-build-jaxlib-0.4.28-deps.tar.gz.drv':
         specified: sha256-VGNMf5/DgXbgsu1w5J1Pmrukw+7UO31BNU+crKVsX5k=
            got:    sha256-vAF5JwpINIp4pn1tFFl5059m/8/hn2cmEia04h9hHAw=
error: 1 dependencies of derivation '/nix/store/xza31n967qncpwinwyb62bf8a16c31vn-bazel-build-jaxlib-0.4.28.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kl4wc1fl4jwl169f5zp79lqfjdf66nv8-python3.11-jaxlib-0.4.28.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0xxkiqnajmcw1v7pb0grpnv827wn8h7i-jax-devshell-env.drv' failed to build
```

The commit `a71e96` is from the `nixos-unstable` branch. The commit `70bdad` was the only commit I found after going through multiple issues and threads which worked on my system.

I have also observed this issue when compiling `tensorflowWithCuda` (https://github.com/NixOS/nixpkgs/issues/317090), so the issue of build failures due to bazel hash mismatch isn't just limited to `jaxlib`. So, I don't think that this issue has been properly resolved yet.
