From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: add mailutils support
Date: Tue, 26 Mar 2024 12:57:11 +0000
Message-ID: <291209.c2020358889@nixpkgs.nixlore.dev>
In-Reply-To: <291209@nixpkgs.nixlore.dev>
References: <291209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291209#issuecomment-2020358889
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But if I overlay

> If I am not misunderstanding you, it looks like an overlay.
>
> https://ryantm.github.io/nixpkgs/using/overlays/ https://nixos-and-flakes.thiscute.world/nixpkgs/overlays https://nixos.wiki/wiki/Overlays

I don't think that's quite the same;
```
$ nix build --print-build-logs --impure --expr 'let pnew = builtins.getFlake "github:nixos/nixpkgs/pull/291209/head"; pold = import <nixpkgs> { overlays = [ (self: super: { inherit (pnew.legacyPackages.${pold.system}) emacs; }) ]; }; in pold.emacs'
```
Will build this entire Emacs from staging, with all its dependencies from staging. I want to just try out your patch as if it were applied to my existing nixpkgs, say nixpkgs-unstable. So with everything as-is in pold. Not pulling in the world and rebuilding it based on its current position in pnew.

If anything it's more like a "reverse overlay" if that makes sense?

E.g. these should not be the same derivation:
```
mbp23:tmp user$ nix-instantiate -E 'let pnew = builtins.getFlake "github:nixos/nixpkgs/pull/291209/head"; pold = import <nixpkgs> { overlays = [ (self: super: { inherit (pnew.legacyPackages.${pold.system}) emacs; }) ]; }; in pold.emacs'
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/cp6zm6669w6ra2xf4j35iq65gmnj3p7i-emacs-29.2.drv
mbp23:tmp user$ nix-instantiate -E 'let pnew = builtins.getFlake "github:nixos/nixpkgs/pull/291209/head"; pold = import <nixpkgs> { overlays = [ (self: super: { inherit (pnew.legacyPackages.${pold.system}) emacs; }) ]; }; in pnew.legacyPackages.${pold.system}.emacs'
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/cp6zm6669w6ra2xf4j35iq65gmnj3p7i-emacs-29.2.drv
```
