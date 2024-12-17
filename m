From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Numba: no cuda support detected?
Date: Tue, 17 Dec 2024 10:49:09 +0000
Message-ID: <365262.c2548127670@nixpkgs.nixlore.dev>
In-Reply-To: <365262@nixpkgs.nixlore.dev>
References: <365262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365262#issuecomment-2548127670
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ConnorBaker Thanks for the tip! I guess I got it running now to a point I can work with!

I experimented with `getDev` and `getLib` and got this:
```nix
nix-repl> "${lib.getDev pkgs.cudaPackages.cuda_nvcc}"
"/nix/store/3v3r8yyfrpjkwb3mzpwvz77ybpsp7wgp-cuda_nvcc-12.4.99"

nix-repl> "${lib.getLib pkgs.cudaPackages.cuda_nvcc}"
"/nix/store/3v3r8yyfrpjkwb3mzpwvz77ybpsp7wgp-cuda_nvcc-12.4.99"

nix-repl> "${lib.getBin pkgs.cudaPackages.cuda_nvcc}"
"/nix/store/3v3r8yyfrpjkwb3mzpwvz77ybpsp7wgp-cuda_nvcc-12.4.99"

nix-repl> "${lib.getExe pkgs.cudaPackages.cuda_nvcc}"
"/nix/store/3v3r8yyfrpjkwb3mzpwvz77ybpsp7wgp-cuda_nvcc-12.4.99/bin/nvcc"

nix-repl> "${lib.getDev pkgs.cudaPackages.cuda_nvrtc}"
"/nix/store/yyag2ikqh0nvbjw193lar506q41vhknl-cuda_nvrtc-12.4.99-dev"

nix-repl> "${lib.getLib pkgs.cudaPackages.cuda_nvrtc}"
"/nix/store/4q7rxvd6dwnkrsyiif4f75xh1l6xcjz5-cuda_nvrtc-12.4.99-lib"

nix-repl> "${lib.getDev pkgs.cudaPackages.cuda_cudart}"
"/nix/store/c9ssqifwhvxnrk2s4j1mxkmsw1jwnd5f-cuda_cudart-12.4.99-dev"

nix-repl> "${lib.getLib pkgs.cudaPackages.cuda_cudart}"
"/nix/store/x9lnlkmvfvvph8r723z3vrkv0r2fh1fa-cuda_cudart-12.4.99-lib"
```

`cuda_nvcc` can be just included like that, no need to differentiate, while `nvrtc` and `cudart` could need both `dev` and `lib`. Nevertheless, I didn't really need all of them.
What really made the trick work, is the `postBuild` hook of `symlinkJoin`:
```
cuda-symlink = pkgs.symlinkJoin {
  name = "cudatoolkit";
  paths = with pkgs.cudaPackages; [
    cudatoolkit
    # cuda_nvcc
    # (lib.getLib cuda_nvrtc)
    # (lib.getDev cuda_nvrtc)
    # (lib.getLib cuda_cudart)
    # (lib.getDev cuda_cudart)
    (lib.getStatic cuda_cudart)
  ];
  postBuild = ''
    ln -s $out/lib $out/lib64
  '';
};
```
Seems like only `cudatoolkit` and the static library of `cuda_cudart` are needed and in the hook I made a symlink of the `lib64` folder. Since I am using a flake, I just exported a `CUDA_HOME` variable pointing to my `cuda-symlink` derivation and now `numba -s` displays everything nicely!

How should be proceed on this topic? Maybe "fix" this upstream too?
