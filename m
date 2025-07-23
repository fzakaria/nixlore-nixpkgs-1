From: "itpropro" <itpropro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: oterm (collateral damage of `textual` being now marked as broken)
Date: Wed, 23 Jul 2025 12:44:49 +0000
Message-ID: <425335.c3107944291@nixpkgs.nixlore.dev>
In-Reply-To: <425335@nixpkgs.nixlore.dev>
References: <425335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425335#issuecomment-3107944291
X-GitHub-Login: itpropro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The blast radius is pretty huge, nearly all my host configs stopped working on unstable. I have so far identified over 20 packages impacted besides the ones already called out in this thread.
If there is anything that can be done to get textual fixed, I would be happy to help.

EDIT: This is the overlay I use if someone needs it using the 07-08 hash from @gepbird

flake.nix
```
pinned-textual-nixpkgs.url = "github:nixos/nixpkgs/9b008d60392981ad674e04016d25619281550a9d";
```

home.nix
```
{inputs, ...}: {
  nixpkgs.overlays = [
    ...
    (import ../../homeManagerModules/overlays/textual.nix
      {
        pinnedTextual = inputs."pinned-textual-nixpkgs";
      })
  ];
...
```

overlays/textual.nix
```
{pinnedTextual}:
final: prev: rec {
  python3Packages =
    prev.python3Packages
    // {
      textual =
        pinnedTextual.legacyPackages.${prev.system}.python3Packages.textual;
    };
}

```
