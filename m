From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot install just Symbols Only Nerd Font
Date: Thu, 20 Jun 2024 16:21:54 +0000
Message-ID: <321263.c2181086005@nixpkgs.nixlore.dev>
In-Reply-To: <321263@nixpkgs.nixlore.dev>
References: <321263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321263#issuecomment-2181086005
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea so it seems to me that the main problem with this expression is that it may run out of memory if you want to choose only a single font - I too remember experiencing something similar in the past... @auroraanna could you share please exactly what expression failed to build for you do to a memory issue? I bet the memory issue you encountered can be reproduced on your machine with:

```sh
nix build --print-build-log --impure \
  --expr 'with (builtins.getFlake "nixpkgs").legacyPackages.${builtins.currentSystem};
    nerdfonts.override {
      fonts = [
        "NerdFontsSymbolsOnly"
    ];
  }'
```
