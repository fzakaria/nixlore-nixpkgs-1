From: "jrbp" <jrbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: micromamba not running correctly
Date: Fri, 18 Oct 2024 00:41:34 +0000
Message-ID: <278397.c2420983558@nixpkgs.nixlore.dev>
In-Reply-To: <278397@nixpkgs.nixlore.dev>
References: <278397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278397#issuecomment-2420983558
X-GitHub-Login: jrbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to do something like the following (this is an untested adaptation from my flake version where I use conda-lock).
```nix
{pkgs ? import <nixpkgs> {}}: let
  mambaactivation = pkgs.writeText "mambaactivation" ''
    set -e
    export MAMBA_ROOT_PREFIX=${builtins.getEnv "PWD"}/.mamba
    eval "$(micromamba shell hook --shell=bash)"
    micromamba activate
    micromamba install --yes -f conda-requirements.txt -c conda-forge
    set +e
  '';
  fhs = pkgs.buildFHSEnv {
    name = "mamba-env";
    targetPkgs = _: [pkgs.micromamba];
    runScript = "bash --rcfile <(cat $\{HOME\}/.bashrc ${mambaactivation})";
  };
in
  fhs.env

```
This will always bring you to a bash shell, though usually with e.g. direnv I can stay in zsh when using devShells.
