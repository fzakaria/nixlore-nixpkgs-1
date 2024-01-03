From: "torgeir" <torgeir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: poetry with python 3.8 `sphinx-7.2.6 not supported for interpreter python3.8`
Date: Wed, 03 Jan 2024 09:58:44 +0000
Message-ID: <268731.c1875108077@nixpkgs.nixlore.dev>
In-Reply-To: <268731@nixpkgs.nixlore.dev>
References: <268731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268731#issuecomment-1875108077
X-GitHub-Login: torgeir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that this is inconvenient and would appreciate a fix like the one suggested. Hit this issue with a simple dev shell with python38, black and flake8
```nix
{ pkgs ? import <nixpkgs> { } }:
with pkgs;
mkShell {
  packages = with pkgs;
    [ (python38.withPackages (ps: with ps; [ black flake8 ])) ];
}
```
