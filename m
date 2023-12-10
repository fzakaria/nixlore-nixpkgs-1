From: "hgmich" <hgmich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gerbil 0.18 cannot produce working executables on macOS
Date: Sun, 10 Dec 2023 15:18:05 +0000
Message-ID: <272967.c1848993731@nixpkgs.nixlore.dev>
In-Reply-To: <272967@nixpkgs.nixlore.dev>
References: <272967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272967#issuecomment-1848993731
X-GitHub-Login: hgmich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @holmesmr Can you try the latest 0.18.1 from nixpkgs `master`? It works for me and hopefully should work for you. Weird that it doesn't work for you in 0.18.

Unless I'm missing something, 0.18.1 doesn't appear to be in nixpkgs master: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/gerbil/default.nix#L5 (permalink to current rev: https://github.com/NixOS/nixpkgs/blob/9a8c7261525fce16e990736b9a514d2aeb4ee95e/pkgs/development/compilers/gerbil/default.nix#L5)

I'm using flakes rather than `nix-shell` directly, but I've tried both having a `devShell` with `gerbil` and `gerbil-unstable` in `buildInputs`, and also the following flake using `pkgs.gerbil-support.gerbilPackage`:
```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  description = "A very basic gerbil flake";

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem
      (system:
        let
          pkgs = import nixpkgs { inherit system; };
          gerbilPkg = pkgs.gerbil-support.gerbilPackage {
            pname = "hello";
            version = "0.1.0";
            pre-src = {
              fun = (d: d.src);
              src = ./.;
            };
            gerbil-package = "hello";
            meta = {};
          };
        in with pkgs; {
          devShell = mkShell {
            buildInputs = [
              # gerbil-unstable
              gerbilPkg
            ];
          };
          defaultPackage = gerbilPkg;
        }
      );
}
```
The result of building this is the same, though:
```console
$ nix develop                                                                                                                                                                                             
bash-5.2$ which hello
/nix/store/dx63kms3kw13p3a7xinnfn97kkd4vdff-hello-0.1.0/bin/hello
bash-5.2$ hello
dyld[76209]: Library not loaded: /private/tmp/nix-build-gerbil-unstable-2023-10-13.drv-0/source/build/lib/libgerbil.so
  Referenced from: <no uuid> /nix/store/dx63kms3kw13p3a7xinnfn97kkd4vdff-hello-0.1.0/gerbil/bin/hello
  Reason: tried: '/private/tmp/nix-build-gerbil-unstable-2023-10-13.drv-0/source/build/lib/libgerbil.so' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/private/tmp/nix-build-gerbil-unstable-2023-10-13.drv-0/source/build/lib/libgerbil.so' (no such file), '/private/tmp/nix-build-gerbil-unstable-2023-10-13.drv-0/source/build/lib/libgerbil.so' (no such file), '/usr/local/lib/libgerbil.so' (no such file), '/usr/lib/libgerbil.so' (no such file, not in dyld cache)
Abort trap: 6
bash-5.2$ 
```
