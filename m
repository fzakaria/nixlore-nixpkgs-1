From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `<pkg>.overridePythonAttrs { .. }` does not support `.override`
Date: Sat, 07 Nov 2026 00:55:18 +0000
Message-ID: <370936.c6699941196@nixpkgs.nixlore.dev>
In-Reply-To: <370936@nixpkgs.nixlore.dev>
References: <370936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370936#issuecomment-6699941196
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the other hand, `overridePythonAttrs` exists in the returned drv of `override {}`:
```nix
nix-repl> (pkgs.python3Packages.aiohttp.override {}).overridePythonAttrs
«lambda overridePythonAttrs @ «https://releases.nixos.org/nixos/26.05/nixos-26.05.13446.7dcdd87373d7/nixexprs.tar.zst»/pkgs/development/interpreters/python/python-packages-base.nix:49:33»
```
