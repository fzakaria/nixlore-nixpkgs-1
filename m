From: "paulgrow-octane" <paulgrow-octane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pre-commit leaking dependencies in PATH and PYTHONPATH
Date: Tue, 09 Sep 2025 17:01:12 +0000
Message-ID: <369860.c3271555937@nixpkgs.nixlore.dev>
In-Reply-To: <369860@nixpkgs.nixlore.dev>
References: <369860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369860#issuecomment-3271555937
X-GitHub-Login: paulgrow-octane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's definitely unexpected and **hard to debug** behavior:

https://github.com/user-attachments/assets/47405ce5-6a0c-4eae-ba8c-64c9bf0fb62f

my workaround is:
```nix
{
  pkgs ? import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/refs/tags/25.05.tar.gz") { },
}:
let
  # pkgs.pre-commit exposes its runtime python version (3.12) so we wrap it to avoid this
  precommitWrapped = pkgs.writeShellScriptBin "pre-commit" ''
    exec ${pkgs.pre-commit}/bin/pre-commit "$@"
  '';
in
pkgs.mkShell {
  buildInputs = [
    pkgs.python313
    precommitWrapped
  ];
}
```
