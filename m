From: "jayveesea" <jayveesea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: micromamba not running correctly
Date: Fri, 05 Jan 2024 02:01:55 +0000
Message-ID: <278397.c1878008962@nixpkgs.nixlore.dev>
In-Reply-To: <278397@nixpkgs.nixlore.dev>
References: <278397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278397#issuecomment-1878008962
X-GitHub-Login: jayveesea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ahh, I see.  I also need `-c conda-forge` at the end or add `micromamba config append channels conda-forge` to the nix shell.

It seems like less hassle when using just the `base` environment.  In fact, as of now, the instructions from [here](https://nixos.wiki/wiki/Python#micromamba) seem to work ok if just a base environment is needed.
``` nix
{ pkgs ? import <nixpkgs> {}}:
let
  fhs = pkgs.buildFHSUserEnv {
    name = "my-fhs-environment";

    targetPkgs = _: [
      pkgs.micromamba
    ];

    profile = ''
      set -e
      eval "$(micromamba shell hook -s bash)"
      export MAMBA_ROOT_PREFIX=${builtins.getEnv "PWD"}/.mamba
      micromamba activate
      micromamba install --yes -f conda-requirements.txt -c conda-forge
      set +e
    '';
  };
in fhs.env
```
