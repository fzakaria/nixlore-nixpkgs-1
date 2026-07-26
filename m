From: "solitarywalker" <solitarywalker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keras package no longer imports in python environment
Date: Sun, 26 Jul 2026 14:20:27 +0000
Message-ID: <314235.c5083868204@nixpkgs.nixlore.dev>
In-Reply-To: <314235@nixpkgs.nixlore.dev>
References: <314235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314235#issuecomment-5083868204
X-GitHub-Login: solitarywalker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keras with CUDA version:
```.nix
environment = {
  systemPackages = with pkgs; [
    (
      let
        python313WithCuda = python313.override {
          self = python313WithCuda;
          packageOverrides = _: prev: {
            tensorflow-bin = prev.tensorflow-bin.override { cudaSupport = true; };
          };
        };
      in
      python313WithCuda.withPackages (ps: with ps; [
        keras
      ])
    )
  ];
};
```
