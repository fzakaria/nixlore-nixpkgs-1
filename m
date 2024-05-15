From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Defining variables with default values in package arguments can lead to problems
Date: Wed, 15 May 2024 08:30:13 +0000
Message-ID: <309892.c2111892363@nixpkgs.nixlore.dev>
In-Reply-To: <309892@nixpkgs.nixlore.dev>
References: <309892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309892#issuecomment-2111892363
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would say  that if you need to pass `doCheck`, `src`, `patches` or other `mkDerivation` arguments, you are not calling a package but a package builder/factory, so you should not use `callPackage`. And if your goal is to be overridable, those can be overridden nicely with `overrideAttrs` (assuming `finalAttrs` pattern) without having to stuff them into package expression arguments.

And if you are doing that trying to follow DRY or something, that is just more mess. Especially since using `callPackage` inside `callPackage` will break `override` anyway https://github.com/NixOS/nixpkgs/pull/311780#discussion_r1601106653

The boolean/enum feature parameters are also ugly but at least they typically follow consistent naming pattern that is unlikely to conflict.

Lastly, as for internal packages, it might be fine if they are not overridable. They are often temporary or tied to the main derivation closely enough that the need to override them should be rare.

Though if we really want to, …
we could create a private scope and call the package from within – something like the example below. Then it would be just possible to use override like with any other package `mainProgram.override (old: { internalLib = old.internalLib.overrideAttrs …; })`

### `pkgs/top-level/all-packages.nix`
```nix
# …
my-program = import pkgs/applications/my-program { inherit pkgs lib; };
# …
```
### `pkgs/applications/my-program/default.nix`
```nix
{ pkgs, lib }:

let
  privateScope = lib.makeScope pkgs.newScope (self:
    let
      inherit (self) callPackage;
    in {
      internalLib = callPackage ./foo {};
      # depends on internalLib
      mainProgram = callPackage ./prog {};
    }
  );

in
privateScope.mainProgram
```
