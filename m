From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hdf5 missing from $NIX_LD_LIBRARY_PATH
Date: Sat, 17 May 2025 16:07:06 +0000
Message-ID: <317539.c2888473866@nixpkgs.nixlore.dev>
In-Reply-To: <317539@nixpkgs.nixlore.dev>
References: <317539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317539#issuecomment-2888473866
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The standard way to develop a package under nix is `nix-shell` see https://nix.dev/guides/recipes/python-environment.html or https://nixos.wiki/wiki/Python

That way you "install" your own development shell whilest not clobbering other packages you have installed for system/user-wide packages.

So your `shell.nix` would be
```nix
let
  pkgs = mport <nixpkgs> { };
  pyenv = pkgs.python3.withPackages (pp: with pp; [
    tables
  ]);
in
pkgs.mkShell {
  buildInputs = [
    pyenv
  ];
};
```
