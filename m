From: "Konecho" <Konecho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: verilator: 'zlib.h' file not found
Date: Mon, 07 Jul 2025 06:57:30 +0000
Message-ID: <385213.c3043700893@nixpkgs.nixlore.dev>
In-Reply-To: <385213@nixpkgs.nixlore.dev>
References: <385213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385213#issuecomment-3043700893
X-GitHub-Login: Konecho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the flake environment bellow seems to work, I'm not sure why. However I've run into another waveform generation issue that seems to come from the nix build of verilator.
```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  outputs = inputs: let
    system = "x86_64-linux";
    pkgs = import inputs.nixpkgs {
      inherit system;
    };
  in {
    devShells.${system}.default = pkgs.mkShell {
      buildInputs = with pkgs; [
        verilator
        zlib
      ];
    };
  };
}
```
outputs of your example:
```
- V e r i l a t i o n   R e p o r t: Verilator 5.034 2025-02-24 rev v5.034
- Verilator: Built from 0.027 MB sources in 2 modules, into 0.022 MB in 9 C++ files needing 0.000 MB
- Verilator: Walltime 9.290 s (elab=0.006, cvt=0.029, bld=9.225); cpu 0.072 s on 8 threads; alloced 26.180 MB
```
