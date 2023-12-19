From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: link circt-llvm headers and libs to circt install dir
Date: Tue, 19 Dec 2023 04:11:35 +0000
Message-ID: <274755.c1862087386@nixpkgs.nixlore.dev>
In-Reply-To: <274755@nixpkgs.nixlore.dev>
References: <274755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274755#issuecomment-1862087386
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. My bad on that one.
As an end user, I just wanted the `firtool` binary and be able to get the libs and headers if needed.

We may have to figure out a better way of building the whole package. But before that can you try if the output of something like this works?
```nix
circt-link = pkgs.symlinkJoin {
  name = "circt-link";
  paths = with pkgs;[
    circt.out
    circt.lib
    circt.dev
    circt.llvm.out
    circt.llvm.lib
    circt.llvm.dev
  ];
};
```
  Flake version
```nix
{
  description = "circt-link flake";
  inputs.nixpkgs.url = "nixpkgs/nixos-unstable";
  outputs = { self, nixpkgs }:
    let
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
    in
    {
      packages.x86_64-linux.default = pkgs.symlinkJoin {
        name = "circt-link";
        paths = with pkgs;[
          circt.out
          circt.lib
          circt.dev
          circt.llvm.out
          circt.llvm.lib
          circt.llvm.dev
        ];
      };
    };
}
```
