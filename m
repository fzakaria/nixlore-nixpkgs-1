From: "uttarayan21" <uttarayan21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pylyzer-0.0.51
Date: Fri, 22 Mar 2024 18:27:32 +0000
Message-ID: <295735.c2015676505@nixpkgs.nixlore.dev>
In-Reply-To: <295735@nixpkgs.nixlore.dev>
References: <295735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295735#issuecomment-2015676505
X-GitHub-Login: uttarayan21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

overlay that works for now
```nix
[
  (final: prev: {
    pylyzer = prev.pylyzer.override {
      rustPlatform = final.makeRustPlatform {
        rustc = final.pkgs.rust-bin.stable."1.75.0".default;
        cargo = final.pkgs.cargo;
      };
    };
  })
  (import (builtins.fetchTarball {
    url = "https://github.com/oxalica/rust-overlay/archive/master.tar.gz";
    sha256 = "sha256:1k1d7bkx6kdqcvawsm2mm2rd8a0apfkx5y6m1lzr8lxv3bimp4ry";
  }))
]
```
