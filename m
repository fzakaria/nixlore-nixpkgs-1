From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv: misc cleanups; fix CUDA build
Date: Wed, 18 Sep 2024 05:35:29 +0000
Message-ID: <339619.c2357541348@nixpkgs.nixlore.dev>
In-Reply-To: <339619@nixpkgs.nixlore.dev>
References: <339619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339619#issuecomment-2357541348
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a weird thing I stumbled upon while building `python3.pkgs.opencv4`:
```nix
let
  nixpkgs = builtins.getFlake "github:NixOS/nixpkgs/nixos-unstable"; # 99dc8785f6a0adac95f5e2ab05cc2e1bf666d172
  pkgs = import nixpkgs {
    system = "x86_64-linux";
    config.cudaSupport = true;
    config.allowUnfree = true;
    overlays = [(fin: _: { cudaPackages = fin.cudaPackages_12_3; })]; 
  }; 
in pkgs.opencv4.override { enablePython = true; }
```
builds fine, i.e. `enablePython = true;` might be an alternative to `enableLto = false;`. 

This is not a suggestion to replace one for the other, I don't know which is better. But it might help while looking into why LTO is broken.
