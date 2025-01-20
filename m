From: "cybardev" <cybardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyxel: No module named 'pyxel.cli'
Date: Mon, 20 Jan 2025 04:54:31 +0000
Message-ID: <359836.c2601365206@nixpkgs.nixlore.dev>
In-Reply-To: <359836@nixpkgs.nixlore.dev>
References: <359836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359836#issuecomment-2601365206
X-GitHub-Login: cybardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this `shell.nix` that doesn't work (because of the titular error), but switching to unstable (commented out) fixes it (but I don't want unstable just for the maturin fix):
```nix
{
  pkgs ? import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/nixos-24.11.tar.gz") { },
  # pkgs ? import (fetchTarball "https://nixos.org/channels/nixos-unstable/nixexprs.tar.xz") { },
}:
pkgs.mkShell {
  nativeBuildInputs = with pkgs.buildPackages; [ python313Full pyxel ];
}
```
What's the current recommended way for using `pyxel` in `24.11`?
---
There's this workaround, but I'd prefer not to have a `venv`:
```nix
{
  pkgs ? import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/nixos-24.11.tar.gz") { },
}:
let
  PYXEL_VERSION = "2.3.0";
in
pkgs.mkShell {
  nativeBuildInputs = with pkgs.buildPackages; [ python313Full ];
  shellHook = ''
    python -m venv .venv
    source .venv/bin/activate
    pip install pyxel==${PYXEL_VERSION}
  '';
}
```
