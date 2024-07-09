From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `cava`: Cava is built without SDL and OpenGL Support
Date: Tue, 09 Jul 2024 18:46:48 +0000
Message-ID: <320129.c2218411636@nixpkgs.nixlore.dev>
In-Reply-To: <320129@nixpkgs.nixlore.dev>
References: <320129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320129#issuecomment-2218411636
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ForceConstant that's not an option within cava itself, but rather a "derivation flag": https://github.com/NixOS/nixpkgs/blob/nixos-24.05/pkgs/applications/audio/cava/default.nix#L15

`cava.override { withSDL2 = true; }` returns another derivation where the `withSDL2` flag is set true.
That in turn, builds the SDL2 support into cava.

You can test it in a REPL:
```
nix repl
:l <nixpkgs> 
```
Then you can run
```
:b (cava.override { withSDL2 = true; })
```
The resulting store path will contain cava + SDL2 support.

In short, just replace `cava` with `(cava.override { withSDL2 = true; })` in your Nix configs to make sure it's built with SDL2 support.
