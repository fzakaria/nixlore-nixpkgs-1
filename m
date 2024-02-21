From: "goatchurchprime" <goatchurchprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: esphome: Component not found: font.
Date: Wed, 21 Feb 2024 19:34:48 +0000
Message-ID: <272334.c1957764157@nixpkgs.nixlore.dev>
In-Reply-To: <272334@nixpkgs.nixlore.dev>
References: <272334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272334#issuecomment-1957764157
X-GitHub-Login: goatchurchprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still not working for me, no matter what.

I've checked everything I can, including the pillow version 10.2.0, which is correct in latest unstable.  I am not able to isolate the problem.  The error is too unhelpful in not saying why the font component is broken.

I've been reduced to doing the following (because I have no alternative):

pip-shell.nix:
```nix
{ pkgs ? import <nixpkgs> {} }:
(pkgs.buildFHSUserEnv {
  name = "pipzone";
  targetPkgs = pkgs: (with pkgs; [
    python311
    python311Packages.pip
    python311Packages.virtualenv
  ]);
  runScript = "bash";
}).env
```
Then

> export NIXPKGS_ALLOW_UNFREE=1
> nix-shell pip-shell.nix
> python -m venv venv_esphome    # [ONCE]
> source venv_esphome/bin/activate
> pip install esphome    # [ONCE]

try esphome compiling something with a font to get:

* Please install the pillow python package to use this feature. (pip install "pillow==10.2.0").

> pip install "pillow==10.2.0" # [ONCE]
