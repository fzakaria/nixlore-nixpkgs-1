From: "naillizard" <naillizard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: azure-cli: Could not start dynamically linked executable: /home/<user>/.azure/bin/bicep
Date: Wed, 16 Apr 2025 12:13:53 +0000
Message-ID: <279870.c2809394174@nixpkgs.nixlore.dev>
In-Reply-To: <279870@nixpkgs.nixlore.dev>
References: <279870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279870#issuecomment-2809394174
X-GitHub-Login: naillizard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This worked for me

shell.nix
```nix
{pkgs ? import <nixpkgs> {}}: let
  fhs = pkgs.buildFHSUserEnv {
    name = "azure-fhs";
    targetPkgs = pkgs: (with pkgs; [
      azure-cli
      openssl
      direnv
      zlib
      # Add other dependencies if needed
    ]);
  };
in
  fhs.env
```
then either

create an `.envrc` with the following:
```direnv
use nix
```
or simply:
```bash
nix-shell ./shell.nix
```
